<!-- Author(s): Utkarsh Khajuria <utkarshkhajuria55@gmail.com> -->

# cgalpy: CGAL Python Bindings

We introduce bindings that enable the convenient, efficient, and
reliable use of software modules of [https://www.cgal.org/](CGAL)
(Computational Geometry Algorithms Library), which are written in C++,
from within code written in Python.

The bindings exploits [nanobind](https://github.com/wjakob/nanobind),
a lightweight header-only binding generation tool.

## Python Bindings

When running Python code that uses bindings for some C++ modules, one
or more libraries that provide the bindings must be accessible.  A
software package in C++ that adheres to the generic programming
paradigm, such as CGAL, consists of function and class templates;
these templates are instantiated at compile time of the binding
libraries. In other words, the types of the C++ objects that are
bound, that are, instances (instantiated types) of C++ function and
class templates, must be known when the bindings are generated.

## Bindings for CGAL

Instantiated types in CGAL are characterized by long instantiation
chains of C++ class templates. An instantiated type is a template that
has one or more template parameters and every parameter is substituted
by another type that is typically an instance of another
template. While the number of models of most concepts is contained,
the number of potential types of objects that could be bound is
enormous. Offering bindings for all these types in advance is
practically impossible. Moreover, in some cases models need to be
extended with types provided by the user. Our objective is to enable
concurrent bindings, of a great portion of this set, in a convenient
way.

Bindings are generated according to your prescriptions, which enables
the convenient use of any subset of bound object types concurrently.
You can generate a single library that contains bindings for instances
of different CGAL templates, or several libraries (which can be
used concurrently), such that distinct libraries contain different
instances of the same template.

## Installing

### Building with pip

Use an isolated Python environment and a C++17 compiler.
To build and install the bindings directly from GitHub, run

    python -m pip install git+https://github.com/TAU-CGL/cgal-python-bindings.git

Alternatively, build from a local checkout.

    git clone https://github.com/TAU-CGL/cgal-python-bindings.git
    cd cgal-python-bindings
    python -m pip install .

The pip build uses the backend declared in `pyproject.toml`.
It uses Conan 2 to resolve dependencies, including CGAL 6.1.1
as specified in `conanfile.txt`.

The default configuration is defined in `config.cmake`.
It selects the EPEC kernel and enables fixed library naming.
The default binding library is named `CGALPY`.

To customize the bindings, review the options in `config.cmake`
before building from the local checkout.

With fixed naming enabled, different configurations share the same
distribution name. Use separate virtual environments to keep multiple
fixed-name configurations installed independently.

### Building directly with CMake

A direct CMake build requires a C++17 compiler, CMake 3.29.6 or
later, Python, nanobind and a compatible CGAL installation.
The Python build requirements are declared in `pyproject.toml`.
Additional dependencies depend on the selected bindings.

## Building & Running

If you install CGAL from sources, don't forget to set the environment
variable `CGAL_DIR` to point at the CGAL build directory.

As nanobind includes a git submodule, do not forget to issue the
following command after cloning the nanobind repository: ``` git
submodule update --init ``` Also, set the environment variable
`nanobind_DIR` to point at the root of the clone.

Let's say that you would like to generate bindings for the *2D/3D
Kernel* and *2D Arrangements* packages of **CGAL**, and in particular
for the following:

* `Kernel`, and
* `CGAL::Arrangement<GeometryTraits, Dcel>`

where,

* `Kernel` is `CGAL::Exact_predicate_exact_construction_kernel`,
* `GeometryTraits` is `CGAL::Arr_segment_traits_2<Kernel>`, and
* `Dcel` is the default DCEL.

Assuming you have all dependencies installed, type:

    cmake -S <CGALPY_SRC_DIR> -B . -C <CGALPY_SRC_DIR>/cmake/tests/aos2_epec_fixed.cmake -DCMAKE_BUILD_TYPE=Release
    cmake --build . --parallel 2
    pip install src/libs/cgalpy/dist/*.whl

Then, you should be able to execute the program
`<CGALPY_SRC_DIR>/src/python_examples/cgalpy_examples/aos2.py`
where `<CGALPY_SRC_DIR>` is the root of your clone.

The cmake script `<CGALPY_SRC_DIR>/cmake/tests/aos2_epec_fixed.cmake` sets the flags
that are needed for the generation of bindings used in the Python script
`<CGALPY_SRC_DIR>/src/python_examples/cgalpy_examples/aos2.py`. Additional Python example programs that exploit
the bindings reside under `<CGALPY_SRC_DIR>/src/python_examples/cgalpy_examples`. Naturally, different bindings are
needed for different Python scripts.

### Notes
1. The name of the generated `whl` file is platform dependant.
2. If you are operating in a conda virtual environment on Window, set the environment variable
`CONDA_DLL_SEARCH_MODIFICATION_ENABLE` to 1 apriori.
3. If you are not operating in a virtual environment, consider installing as user:

        pip install --user src/libs/cgalpy/dist/*.whl

4. If you repeat the installation, don't forget to force overidding the new bindings:

        pip install --user --force-reinstall src/libs/cgalpy/dist/*.whl

### Additional Targets

At some point you will need bindings for additional instances (I
assume); see Section [**Details**](markdown-header-details) for the
relevant instructions.

Configure with `CGALPY_BUILD_DEV_DOC=ON` to enable the C++
binding-code documentation. Build it from the detached build directory with:

    cmake --build <build-dir> --target CGALPY_CPP_DOC

Configure with `CGALPY_BUILD_DOC=ON` to enable the Python API
documentation. Build it with:

    cmake --build <build-dir> --target <binding-library>_DOC

The Python HTML pages are generated under
`<build-dir>/src/libs/cgalpy/<binding-library>/build/html/`. When
PdfLaTeX is available, the PDF is generated under
`<build-dir>/src/libs/cgalpy/<binding-library>/build/latex/`.

`<binding-library>` is the configured binding-library name. It may be
`CGALPY` or a computed name based on the selected binding options; see
Section [**CGAL** Bindings](#markdown-header-cgal-bindings).

To build every enabled documentation target, use:

    cmake --build <build-dir> --target doc

## Details

For details consult the wiki pages of this repository.
