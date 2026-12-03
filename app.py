#!/usr/bin/env python3
"""
Simple Python application for pipeline demonstration
"""

def hello_world():
    return "Hello from Git-triggered pipeline!"

def get_version():
    return "1.0.0"

if __name__ == "__main__":
    print(hello_world())
    print(f"Version: {get_version()}")
