#!/bin/bash

ansible-galaxy install -r roles/requirements.yml
ansible-galaxy collection install -r collections/requirements.yml
ansible-playbook playbook.yml -i hosts
