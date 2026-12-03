#!/usr/bin/env python3
"""
Simple Python application for pipeline demonstration
Updated version with new features
"""

def hello_world():
    return "Hello from Git-triggered pipeline! (Updated)"

def get_version():
    return "1.1.0"

def new_feature():
    return "This is a new feature added via Git commit"

if __name__ == "__main__":
    print(hello_world())
    print(f"Version: {get_version()}")
    print(new_feature())
