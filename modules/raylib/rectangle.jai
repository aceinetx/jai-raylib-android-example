Rectangle :: struct {
	x: float;
	y: float;
	width: float;
	height: float;

    draw :: (rect: Rectangle, color: Color) #foreign raylib "DrawRectangleRec";

    SplitRectsDirection :: enum {
        HORIZONTAL;
        VERTICAL;
    };

    SplitRectsOptions :: struct {
        direction: SplitRectsDirection = .HORIZONTAL;
        spacing: float = 0;
    };

    split_to_slice :: (rect: Rectangle, rects: []Rectangle, opts: SplitRectsOptions) {
        if rects.count == 0 return;

        total_spacing := opts.spacing * (rects.count - 1);

        if opts.direction == {
        case .HORIZONTAL;
            width := (rect.width - total_spacing) / rects.count;
            x := rect.x;

            for *rects {
                it.* = {x, rect.y, width, rect.height};
                x += width + opts.spacing;
            }
        case .VERTICAL;
            height := (rect.height - total_spacing) / rects.count;
            y := rect.y;

            for *rects {
                it.* = {rect.x, y, rect.width, height};
                y += height + opts.spacing;
            }
        }
    }

    split :: (rect: Rectangle, count: s32, opts: SplitRectsOptions, allocator := context.allocator) -> []Rectangle {
        rects := NewArray(count, Rectangle, allocator = allocator);
        split_to_slice(rect, rects, opts);
        return rects;
    }
}
