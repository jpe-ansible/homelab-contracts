# Groups

`schemas/groups-v1.json` holds the one list of group names. This module checks the group of every guest against it and
returns the guest's Proxmox tag. A missing or unknown group fails the plan.

```hcl
module "groups" {
  source = "git::https://github.com/jpe-ansible/homelab-contracts.git//tofu/modules/groups?ref=v5"

  guests = { for name, guest in var.guests : name => guest.group }
}

# module.groups.tags["example-films"] is "group-media"
```

The prefix keeps a group apart from the tags that select firewall rules, playbooks and backups, some of which use the
same words.
