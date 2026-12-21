feat(streaming): handle incomplete blocks and replayed output

For a block that was cut off, `ContentBlockStopEvent#content_block` is an `incomplete_*` block, and the RBI and RBS types include those blocks.
