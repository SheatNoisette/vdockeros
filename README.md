# V Docker OS

An experiment on the state of the V ecosystem.

This project is a thought experiment: what could a Linux distribution with a V
userland look like?

This project attempts to provide a response by making a Docker container that
tries to assemble what's needed to make it work, with a few creative liberties,
of course (Such as musl dynamic linker and 3rd-party libraries).

## Tools Included written in V

| Tool       | Description                                                     | Link |
|---         |---                                                              |---   |
| Coreutils  | Collection of standard Unix utilities                           | https://github.com/vlang/coreutils |
| Vashell    | Very basic shell                                                | https://github.com/SheatNoisette/vashell |
| Vlsh       | More advanced shell                                             | https://github.com/davidsatimewallin/vlsh |
| vping      | Basic IP ping tool                                              | https://github.com/SheatNoisette/vping |
| vahexdump  | Basic Hexdump like utility                                      | https://github.com/SheatNoisette/vahexdump |
|text_editor | Simple text editor from V examples - MIT Licensed               | https://github.com/vlang/v/blob/master/examples/term.ui/text_editor.v |
| vaed       | Barebone ed clone                                               | https://github.com/SheatNoisette/vaed |

More tools will be added, soon.

## Usage

Docker is required!

Clone the project:
```bash
$ git clone --recursive https://github.com/SheatNoisette/vdockeros.git
```

Build the project:
```
./build.sh
```
This will build the Docker image and create the rootfs with the V userland tools.

Run the environment:
```
./run.sh
```
This will start a chrooted environment with the V-based tools available.

## Limitations

- Currently only supports aarch64 architecture (hardcoded for now)
- Use a very limited build system
- Hardcoded docker

## License

Licensed under the MIT License, see `LICENSE` for more details.
