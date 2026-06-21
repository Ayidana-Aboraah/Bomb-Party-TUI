const std = @import("std");

pub fn build(b: *std.Build) void {
    const windows = b.option(bool, "windows", "Target Microsoft Windows") orelse false;

    const exe = b.addExecutable(.{
        .name = "pop",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            // .target = b.graph.host,
            .target = b.resolveTargetQuery(.{
                .os_tag = if (windows) .windows else null,
            }),
        }),
    });

    const zigzag = b.dependency("zigzag", .{
        .target = b.graph.host,
        // .optimize = optimize,
    });

    exe.root_module.addImport("zigzag", zigzag.module("zigzag"));

    b.installArtifact(exe);

    const run_exe = b.addRunArtifact(exe);
    const run_step = b.step("run", "Run the App");
    run_step.dependOn(&run_exe.step);
}
