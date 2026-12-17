%% Read Images

clear all; close all; clc;

currentPath = pwd;
root = currrentPath + "/Experimental Data/";

inventory_file = "DataInventory.xlsx";

inventory = readtable(root+inventory_file,"ReadVariableNames",true);

%% Initialize CAD Models
matrix_img = imread(root + 'CAD/matrix.png');
if size(matrix_img, 3) > 1, matrix_img = rgb2gray(matrix_img); end
matrix_mask = matrix_img > 0; % Adjust threshold if background isn't pure black
cad_mask = matrix_mask;
cad_outer_boundary = imfill(cad_mask, 'holes');
cad_bright = sum(cad_mask, 'all');
internal_dark_mask = cad_outer_boundary & ~cad_mask;
cad_dark = sum(internal_dark_mask, 'all');
matrix_ratio = cad_bright / cad_dark;
matrix_sum_mm2 = sum(cad_bright, 'all') * (1 / 38.6)^2;
matrix_pdms_sum_mm2 = sum(cad_bright, 'all') * (1 / 19.3)^2;

swoop_img = imread(root + 'CAD/swoop.png');
swoop_img(swoop_img==0) = 240;

if size(swoop_img, 3) > 1, swoop_img = rgb2gray(swoop_img); end
swoop_mask = swoop_img < 240; % Adjust threshold if background isn't pure black
r = 1;                      % thickness radius (pixels)
se = strel('disk', r, 0);   % structuring element
swoop_mask = imdilate(swoop_mask, se);


%% Loop Through Samples
for sample = 1:48
    sample_name = inventory.SampleID{sample};        % record sample ID
    folder = root + inventory.Folder(sample);  % access sample folder

    if strcmp(inventory.Geometry{sample}, 'matrix')
        cad_mask = matrix_mask;
        cad_img = matrix_img;
        cad_ratio = matrix_ratio;
        cad_sum_mm2 = matrix_sum_mm2;
    elseif strcmp(inventory.Geometry{sample}, 'target')
        cad_mask = target_mask;
        cad_img = target_img;
        cad_ratio = target_ratio;
        cad_sum_mm2 = target_sum_mm2;
    elseif strcmp(inventory.Geometry{sample}, 'cross')
        cad_mask = cross_mask;
        cad_img = cross_img;
        cad_ratio = cross_ratio;
        cad_sum_mm2 = cross_sum_mm2;
    elseif strcmp(inventory.Geometry{sample}, 'swoop')
        cad_mask = swoop_mask;
        cad_img = swoop_img;
    end

%% Image Processing and Masking
if strcmp(inventory.Material{sample}, 'pdms') && (sample > 3)
    cad_sum_mm2 = matrix_pdms_sum_mm2;
    imgFile = {dir(fullfile(folder, '*.tif')).name}; % find png image

    stereoImg = imread(folder + "/" + imgFile{1});
    figure('Name', 'Image', 'Color', 'w');
    imshow(stereoImg)
    hsv_img = rgb2hsv(stereoImg);

            hue_min = 0.88;
            hue_max = 0.99;
            sat_min = 0.0;
            sat_max = 0.99;
            val_min = 0.0;
            val_max = 0.99;

            % NOTE: some samples have alternate thresholds, noted in
            % inventory

            hue = hsv_img(:,:,1);
            saturation = hsv_img(:,:,2);
            value = hsv_img(:,:,3);
    binaryMask = (hue >= hue_min) & (hue <= hue_max) & ...
                (saturation >= sat_min) & (saturation <= sat_max) &...
                (value >= val_min) & (value <= val_max);
    figure('Name', 'Masked', 'Color', 'w');
    imshow(binaryMask)  

elseif strcmp(inventory.Material{sample}, 'fiber')
    imgFile = {dir(fullfile(folder, '*.tif')).name}; % find png image

    stereoImg = imread(folder + "/" + imgFile{1});
    
    figure('Name', 'Image', 'Color', 'w');
    imshow(stereoImg)
    
    hsv_img = rgb2hsv(stereoImg);
    hsv_img(hsv_img==0) = NaN;
  
    binaryMask = hsv_img(:, :, 3) < inventory.BrightThreshold(sample);
    %binaryMask = hsv_img(:, :, 3) < 0.38;
    figure('Name', 'Masked', 'Color', 'w');
    imshow(binaryMask)
else
    imgFile = {dir(fullfile(folder, '*.tif')).name}; % find stereo image

    stereoImg = imread(folder + "/" + imgFile{1});

    
    stereoImg = mat2gray(stereoImg); % Rescales to [0, 1]
    figure('Name', 'Image', 'Color', 'w');
    imshow(stereoImg)
    
    % if strcmp(class(stereoImg), 'uint16')
    %     brightThreshold = 25000;
    % elseif strcmp(class(stereoImg), 'uint8')
    %     brightThreshold = 55;
    % end
    brightThreshold = inventory.BrightThreshold(sample);
    figure('Name', 'Masked', 'Color', 'w');
    binaryMask = stereoImg > brightThreshold;
    figure
    imshow(binaryMask)

end

%% Image Filtering
  if strcmp(inventory.Material{sample}, 'fiber')
    min_area = 500;
    filtered_mask = bwareaopen(binaryMask, min_area);

    r = 3;                      % thickness radius (pixels)
    se = strel('disk', r, 0);   % structuring element
    filtered_mask = imdilate(filtered_mask, se);

    min_area = 10000;
    filtered_mask = bwareaopen(filtered_mask, min_area);

    part_mask = flipud(fliplr(filtered_mask));
    figure('Name', 'Filtered, Flipped', 'Color', 'w');
    imshow(part_mask)

  else  
    min_area = 100000;
    filtered_mask = bwareaopen(binaryMask, min_area);
    figure('Name', 'Filtered', 'Color', 'w');
    imshow(filtered_mask)

    edges = edge(filtered_mask, 'Canny');
    figure('Name', 'Edges', 'Color', 'w');
    imshow(edges)

    part_mask = filtered_mask;
   
  end 

    img_double = double(part_mask);
    img_double(~part_mask) = NaN;

    % caculate solid vs internal void ratios (not currently reporting)
    part_bright = sum(filtered_mask, 'all');
    internal_dark_mask = part_mask & ~filtered_mask;
    part_dark = sum(internal_dark_mask, 'all');
    pct_ratio = part_bright / part_dark;

    % Count pixels inside the part (ignoring NaNs)
    bright_px = img_double == 1;
    dark_px = img_double== 0;
    
    

%% Normalize and Align Geometry

if strcmp(inventory.Material{sample}, 'fiber')
  
    [h, w] = size(part_mask);
    center = part_mask(:, round(w/2));
    middle = part_mask(round(h/2), :);
    top_fiber = find(center, 1, 'first');
    bot_fiber = find(center, 1, 'last');
    left_fiber = find(middle, 1, 'first');
    right_fiber = find(middle, 1, 'last');
    part_height = bot_fiber - top_fiber;
    part_width = right_fiber - left_fiber;
    part_center = [(top_fiber + (part_height/2)), left_fiber + (part_width/2)];

    [h, w] = size(cad_mask);
    center_cad = cad_mask(:, round(w/2));
    middle_cad = cad_mask(round(h/2), :);
    top_cad = find(center_cad, 1, 'first');
    bot_cad = find(center_cad, 1, 'last');
    left_cad = find(middle_cad, 1, 'first');
    right_cad = find(middle_cad, 1, 'last');
    cad_height = bot_cad - top_cad;
    cad_width = right_cad - left_cad;
    cad_center = [(top_cad + (cad_height/2)), left_cad + (cad_width/2)];

    scale_factor = part_height / cad_height;

    % Rescale cad to part
    cad_img_scaled  = imresize(cad_img, scale_factor, 'bilinear');
    cad_mask_scaled = imresize(cad_mask, scale_factor, 'nearest');
    [h_cad, w_cad] = size(cad_mask_scaled);
    [h_part, w_part] = size(part_mask);
    h_diff = h_part - h_cad;
    w_diff = w_part- w_cad;

    % Crop part_mask and cad_mask to same size
    cad_mask_cropped = zeros(1200, 1920);
    cad_mask_cropped(h_diff+1:end, w_diff+1:end) = cad_mask_scaled;

    figure('Name', 'Scaled Verification Check', 'Color', 'w');
    % Overlays both masks: CAD is Green, Shifted Part is Magenta. Overlaps are White.
    imshowpair(cad_mask_cropped, part_mask, 'falsecolor');
    title('Alignment Check: Green = CAD, Magenta = Part, White = Perfect Match');
  
    
    % Find top marker row
    top_cad_row = find(any(cad_mask_cropped,2), 1);% return row of top element
    top_fiber_row = find(any(part_mask,2), 1);
    delta_Y = top_fiber_row - top_cad_row;
    %delta_Y = 0;
    
    tform = transltform2d(0, delta_Y);
    R_target = imref2d(size(cad_mask_cropped)); % Lock canvas size to the CAD matrix size

    % Shift the part data arrays into the CAD reference frame
    cad_mask_aligned = imwarp(cad_mask_cropped, tform, 'OutputView', R_target, 'Interp', 'nearest');

    figure('Name', 'Aligned Verification Check', 'Color', 'w');
    % Overlays both masks: CAD is Green, Shifted Part is Magenta. Overlaps are White.
    imshowpair(cad_mask_aligned, part_mask, 'falsecolor');
    title('Alignment Check: Green = CAD, Magenta = Part, White = Perfect Match');
    
    % Find top marker column
    top_cad_row = find(any(cad_mask_aligned,2), 1);% return row of top element
    top_cad_col = find(cad_mask_aligned(top_cad_row, :) , 1);
    top_part_col = find(part_mask(top_cad_row, :) , 1);
    delta_X = top_cad_col - top_part_col;
 
    tform = transltform2d(-delta_X, 0);
    %R_target = imref2d(size(cad_mask_aligned)); % Lock canvas size to the CAD matrix size

    % Shift the part data arrays into the CAD reference frame
    cad_mask_aligned = imwarp(cad_mask_aligned, tform, 'OutputView', R_target, 'Interp', 'nearest');

    figure('Name', 'Aligned Verification Check', 'Color', 'w');
    % Overlays both masks: CAD is Green, Shifted Part is Magenta. Overlaps are White.
    imshowpair(cad_mask_aligned, part_mask, 'falsecolor');
    title('Alignment Check: Green = CAD, Magenta = Part, White = Perfect Match');
   

else        
    % Extract structural properties for accurate spatial normalization
    stats_cad  = regionprops(cad_mask, 'BoundingBox', 'Centroid');
    stats_part = regionprops(part_mask, 'BoundingBox', 'Centroid');

    dim_cad  = max(stats_cad(1).BoundingBox(3:4));
    dim_part = max(stats_part(1).BoundingBox(3:4));
    inventory.OD_mm_(sample) = dim_part / inventory.Scale_pxpmm_(sample);

    centroid_cad  = stats_cad(1).Centroid;
    centroid_part = stats_part(1).Centroid;


    % Compare structural sizes to find the upscale factor
    scale_factor = dim_part / dim_cad;

    cad_img_scaled  = imresize(cad_img, scale_factor, 'bilinear');
    cad_mask_scaled = imresize(cad_mask, scale_factor, 'nearest');
    centroid_cad_scaled = centroid_cad * scale_factor;

    % Calculate the vector needed to move the Part center directly to the CAD center
    delta_X = centroid_cad_scaled(1) - centroid_part(1);
    delta_Y = centroid_cad_scaled(2) - centroid_part(2);

    % Create a rigid 2D translation object to move the part data
    tform = transltform2d(delta_X, delta_Y);
    R_target = imref2d(size(cad_img_scaled)); % Lock canvas size to the CAD matrix size

    % Shift the part data arrays into the CAD reference frame
    % (Moving whole pixels keeps the internal px-to-mm ratio completely locked)
    aligned_img_double    = imwarp(img_double, tform, 'OutputView', R_target, 'Interp', 'linear');
    aligned_part_mask     = imwarp(part_mask, tform, 'OutputView', R_target, 'Interp', 'nearest');
    aligned_bright_pixels = imwarp(bright_px, tform, 'OutputView', R_target, 'Interp', 'nearest');

    figure('Name', 'Scaled Verification Check', 'Color', 'w');
    % Overlays both masks: CAD is Green, Shifted Part is Magenta. Overlaps are White.
    imshowpair(cad_mask_scaled, aligned_bright_pixels, 'falsecolor');
    title('Alignment Check: Green = CAD, Magenta = Part, White = Perfect Match');

    % rotate translated part about centroid to adjust angle

    aligned_img_double    = imrotate(aligned_img_double, -(inventory.Angle(sample)), 'bilinear', 'crop');
    aligned_part_mask     = imrotate(aligned_part_mask, -(inventory.Angle(sample)), 'nearest', 'crop');
    aligned_bright_pixels = imrotate(aligned_bright_pixels, -(inventory.Angle(sample)), 'nearest', 'crop');

    figure('Name', 'Rotated Verification Check', 'Color', 'w');
    % Overlays both masks: CAD is Green, Shifted Part is Magenta. Overlaps are White.
    imshowpair(cad_mask_scaled, aligned_bright_pixels, 'falsecolor');
    title('Alignment Check: Green = CAD, Magenta = Part, White = Perfect Match');

    % Combine footprints to see the true unified space bounding box
    combined_footprint = cad_mask_scaled | aligned_part_mask;
    crop_stats = regionprops(combined_footprint, 'BoundingBox');
    bbox = crop_stats(1).BoundingBox;

    % Keep exactly 100 pixels extra padding on the borders
    x_min = max(1, floor(bbox(1)) - 100);
    y_min = max(1, floor(bbox(2)) - 100);
    x_max = min(size(cad_mask_scaled, 2), ceil(bbox(1) + bbox(3)) + 100);
    y_max = min(size(cad_mask_scaled, 1), ceil(bbox(2) + bbox(4)) + 100);

    % Slice down the final grids (pure array cropping)
    cad_mask_cropped       = cad_mask_scaled(y_min:y_max, x_min:x_max);
    cad_img_cropped        = cad_img_scaled(y_min:y_max, x_min:x_max);
    aligned_mask_cropped   = aligned_part_mask(y_min:y_max, x_min:x_max);
    aligned_bright_cropped = aligned_bright_pixels(y_min:y_max, x_min:x_max);
    img_double_cropped     = aligned_img_double(y_min:y_max, x_min:x_max);

    figure('Name', 'Cropped Verification Check', 'Color', 'w');
    % Overlays both masks: CAD is Green, Shifted Part is Magenta. Overlaps are White.
    imshowpair(cad_mask_cropped, aligned_bright_cropped, 'falsecolor');
    title('Alignment Check: Green = CAD, Magenta = Part, White = Perfect Match');
end

%% Compute Discrepancies and Deviations
if strcmp(inventory.Material{sample}, 'fiber')
    % Identify where mismatches happen: both extra material on the outside and missing material/voids on the inside
    mismatch_cad_mask = cad_mask_aligned & (cad_mask_aligned ~= part_mask);
    mismatch_part_mask = part_mask & (cad_mask_aligned ~= part_mask);
    mismatch_sum = sum(mismatch_cad_mask, 'all');
    cad_sum = sum(cad_mask_aligned, 'all');
    part_sum = sum(part_mask, 'all');
    inventory.NormalizedDeviationArea_mm_2_(sample) = mismatch_sum / (inventory.Scale_pxpmm_(sample)^2);
    inventory.NDAPercent(sample) = (mismatch_sum / part_sum) * 100;

    % Calculate the Euclidean distance to the closest CAD edgecl
    distance_from_path = bwdist(cad_mask_aligned);

    % Isolate distance values ONLY to the positive pixels in the mismatch mask
    deviation_map = distance_from_path;
    deviation_map(~mismatch_part_mask) = NaN; % Set everything else to NaN

    % Mean and standard deviation of mismatch distances
    inventory.LocalDeviationMean_mm_(sample) = mean(deviation_map(:), 'omitnan') / inventory.Scale_pxpmm_(sample);
    inventory.LocalDeviationStd_mm_(sample)  = std(deviation_map(:), 'omitnan') / inventory.Scale_pxpmm_(sample);


else    
    printedSurface_mm2 = sum(aligned_bright_cropped, 'all') / (inventory.Scale_pxpmm_(sample)^2);
    %inventory.PrintedSurfaceRatio___(sample) = (printedSurface_mm2 / cad_sum_mm2) * 100;

    % Identify where mismatches happen: both extra material on the outside and missing material/voids on the inside
    mismatch_cad_mask = (cad_mask_cropped ~= aligned_bright_cropped);
    mismatch_sum = sum(mismatch_cad_mask, 'all');
    cad_sum = sum(cad_mask_scaled, 'all');
    inventory.NormalizedDeviationArea_mm_2_(sample) = mismatch_sum / (inventory.Scale_pxpmm_(sample)^2);
    inventory.NDAPercent(sample) = (mismatch_sum / cad_sum) * 100;


    % Calculate the Euclidean distance to the closest CAD edgecl
    cad_edges = edge(cad_mask_cropped, 'Canny');
    distance_from_edge = bwdist(cad_edges);

    % Isolate distance values ONLY to the positive pixels in the mismatch mask
    deviation_map = distance_from_edge;
    deviation_map(~mismatch_cad_mask) = NaN; % Set everything else to NaN

    % Mean and standard deviation of mismatch distances
    inventory.LocalDeviationMean_mm_(sample) = mean(deviation_map(:), 'omitnan') / inventory.Scale_pxpmm_(sample);
    inventory.LocalDeviationStd_mm_(sample)  = std(deviation_map(:), 'omitnan') / inventory.Scale_pxpmm_(sample);

end

%% Plot Deviation Heat Map
geometricHeatMap = figure('Color', 'w');
h_img = imagesc(deviation_map);

if strcmp(inventory.Material{sample}, 'fiber')

    % Force all NaN (transparent) areas to show up as pure white
    visibility_mask = ~isnan(deviation_map) | (part_mask == 1);
    set(h_img, 'AlphaData', visibility_mask);
    set(gca, 'Color', 'w');

    % Apply colormap and style
    colormap(turbo);
    c = colorbar;

    % Adjust limits based on your existing matrix data
    max_err = max(deviation_map(:), [], 'omitnan');
    if isempty(max_err) || isnan(max_err) || max_err == 0, max_err = 1; end
    clim([0, max_err]);
    axis image;

    c.Label.String = 'Distance from CAD Path (mm)';
    colorbar_ticks_mm = c.Ticks / inventory.Scale_pxpmm_(sample);
    c.TickLabels = arrayfun(@(x) sprintf('%.2f', x), colorbar_ticks_mm, 'UniformOutput', false);

    % Scale the displayed numerical text values of the X and Y coordinates
    ax = gca;
    x_ticks_mm = ax.XTick / inventory.Scale_pxpmm_(sample);
    ax.XTickLabel = '';

    % Scale and format Y axis text labels to integer string equivalents
    y_ticks_mm = ax.YTick / inventory.Scale_pxpmm_(sample);
    ax.YTickLabel = '';

    title('Manufacturing Deviation Heat Map');

else

    % Force all NaN (transparent) areas to show up as pure white
    visibility_mask = ~isnan(deviation_map) | (aligned_bright_cropped == 1);
    set(h_img, 'AlphaData', visibility_mask);
    set(gca, 'Color', 'w');

    % Apply colormap and style
    colormap(turbo);
    c = colorbar;

    % Adjust limits based on your existing matrix data
    max_err = max(deviation_map(:), [], 'omitnan');
    if isempty(max_err) || isnan(max_err) || max_err == 0, max_err = 1; end
    clim([0, max_err]);
    axis image;

    c.Label.String = 'Distance from CAD Boundary Edge (mm)';
    colorbar_ticks_mm = c.Ticks / inventory.Scale_pxpmm_(sample);
    c.TickLabels = arrayfun(@(x) sprintf('%.2f', x), colorbar_ticks_mm, 'UniformOutput', false);

    % Scale the displayed numerical text values of the X and Y coordinates
    ax = gca;
    x_ticks_mm = ax.XTick / inventory.Scale_pxpmm_(sample);
    ax.XTickLabel = '';

    % Scale and format Y axis text labels to integer string equivalents
    y_ticks_mm = ax.YTick / inventory.Scale_pxpmm_(sample);
    ax.YTickLabel = '';

    title('Manufacturing Deviation Heat Map');
end

%saveas(geometricHeatMap,folder + "/geometricHeatMap.svg",'svg'); % save svgs to sample folder

end %end to looping through samples

%%
%writetable(inventory, root + inventory_file, 'WriteVariableNames', true); %record new results back to table
