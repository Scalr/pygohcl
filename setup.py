#!/usr/bin/env python

import os
import sys

from setuptools import Extension, find_packages, setup

os.chdir(os.path.dirname(sys.argv[0]) or ".")

setup(
    name="pygohcl",
    use_scm_version=True,
    description="Python bindings for Hashicorp HCL2 Go library",
    long_description=open("README.md", "rt").read(),
    long_description_content_type="text/markdown",
    url="https://github.com/Scalr/pygohcl",
    author="Lee Archer",
    author_email="l.archer@scalr.com",
    classifiers=[
        "Development Status :: 5 - Production/Stable",
        "Programming Language :: Python :: 3.10",
        "Programming Language :: Python :: 3.11",
        "Programming Language :: Python :: 3.12",
        "Programming Language :: Python :: 3.13",
        "Programming Language :: Python :: 3.14",
        "Programming Language :: Python :: 3.15",
        "License :: OSI Approved :: MIT License",
    ],
    packages=find_packages(),
    install_requires=["cffi>=2.0.0"],
    setup_requires=["cffi==2.1.1", "setuptools-golang==2.9.0", "setuptools_scm==10.3.4"],
    build_golang={"root": "github.com/Scalr/pygohcl"},
    ext_modules=[Extension("pygohcl", ["pygohcl.go"])],
    cffi_modules=[
        "pygohcl/build_cffi.py:ffi",
    ],
)
