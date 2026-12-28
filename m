Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465855;
	b=CrQ++leapBNWO3MBxVcKftz3Y6ELC9o7SZvVl1O/0DCODzyODzOKTazOBiZX023nFREN
	 g30KopYUNRSV/HArKvJ187KVxLBw2PC6G1JQps6zr95ATvQBNyWdhw9JjKHEWtBni1fDG
	 kBfezSqKCWNplaIkhWb1hcVVy2YY6Pk4KMCV4Qe4dDmvTabWlDmnzw+h35lBu0+X3sw6X
	 0JLuk/NwUr8zf0oU0I1BorZOpvr6WwwviG4UPuMSZKBQwzLnTOtRDM4pbl5QLYAXh7Mes
	 AUpm2t09rUXDN9UWXvIU2fnXOZ9OTo4LrqqcQeCsffwKVkRw+oloLb3LcZ3laQcCV9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465855;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cqjob+BPedlKH6NWzvdCZnq9P2uUBXt88rtv4p67yc4=;
	b=iMPZQrzTBYEBbwy0qDIyn22DWShA1BGIy2qJgJLcxMIoO2Ry9aW8xRxxCGiTupzxIxdN
	 m4cozjLBE8OKjYcZwMdf5Y9EXrmKqhqLZUmHxnPN9MnC6fTaXdmwqL4QBSYvwcCLaYlE7
	 sWWa1jyvELxjRHzwHnIog0Gcl50jwxMiv2NIo/xeC2Dc+FvUNtQsZ5tofTtsq+oXz/VMG
	 iS62TF73nIj/qCOJtkvKn5y2jStGF4oBjk15VjZVkmNkibn14sHOPmBuPggGjhL4/jyJB
	 4jPqsJvAzQJmw3FB9oQk4BoXay7iNhROPgdSUGfk6vtGxoLMbZ36KGwTs4orrHOKLsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLa+EKKd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA3D606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLa+EKKd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19E241F000D9;
	Mon, 28 Dec 2026 13:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798465855;
	bh=Cqjob+BPedlKH6NWzvdCZnq9P2uUBXt88rtv4p67yc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HLa+EKKdwb1/E6Mn+B/YdFFNwdZJowFVBWkCFZchjp//HPh0OmCABCr1nIgaE6C4h
	 +r2Aq3RRjUZt9EidQFej5BhAx8YThWabWrodUmNhkzVYjvecV0OuVvrArkkFdo5tHt
	 wuDFmQkMa4RXIQfuzGd2xGEBsIgzIRR+rrnUkHxu605WbN2KQUb3eQkredFcWIuDGn
	 autpkqIlRy9IumLbC26Tl+ebhfHN7JCGUxPmF+R/IHUJu3rVA15XeZNsWSQHnQM+d3
	 OaXoYXBD6B9mv/uyb7ou88NkDH+FU1tb6aEDF5fV7qPhjZkd+3rawHR+/CWCU4HsiO
	 bPNTxRaRCX/AQ==
Message-ID: <sashiko-outbox-290498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] media: ipu-bridge: Reattach software nodes to
 re-created devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hielke Kramer" <h.kramer@ztmt.nl>
Cc: linux-usb@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261228133212.262489-2-h.kramer@ztmt.nl>
References: <20261228133212.262489-1-h.kramer@ztmt.nl>
 <20261228133212.262489-2-h.kramer@ztmt.nl>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 13:50:54 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] media: ipu-bridge: static ipu_bridges list lost across module
  reload
- [Medium] media: ipu-bridge: ipu_bridge_reattach_ivsc() always skips
  Intel CVS devices
- [Medium] media: ipu-bridge: unsynchronized access to
  primary->secondary in reattach
- [Medium] media: ipu-bridge: race mutating csi_dev->fwnode during
  device_add/del
- [Medium] media: ipu-bridge: UAF on csi_dev->parent in
  ipu_bridge_reattach_ivsc()
- [Medium] media: ipu-bridge: stale csi_dev->bus in
  ipu_bridge_reattach_ivsc()
--

commit 565a69e7850d68866e19fa982daafaf5fc3326a6
Author: Hielke Kramer <h.kramer@ztmt.nl>

media: ipu-bridge: Reattach software nodes to re-created devices

This commit keeps a list of initialized ipu_bridge instances and, when
ipu_bridge_init() is called on an already-initialized bridge, reattaches
the sensor and IVSC software nodes to re-created devices.

> diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/int=
el/ipu-bridge.c
> index 2a38c4bd8c239..c42f76d0f7c1a 100644
> --- a/drivers/media/pci/intel/ipu-bridge.c
> +++ b/drivers/media/pci/intel/ipu-bridge.c
> @@ -1127,6 +1127,110 @@ EXPORT_SYMBOL_NS_GPL(ipu_bridge_get_ipu6, "INTEL_=
IPU_BRIDGE");
> =20
>  static DEFINE_MUTEX(ipu_bridge_mutex);
> =20
> +/* Bridges set up by ipu_bridge_init(), protected by ipu_bridge_mutex */
> +static LIST_HEAD(ipu_bridges);
> +
> +static struct ipu_bridge *ipu_bridge_find(struct device *dev)
> +{
> +	struct fwnode_handle *fwnode =3D dev_fwnode(dev);
> +	struct fwnode_handle *ipu_fwnode;
> +	struct ipu_bridge *bridge;
> +
> +	list_for_each_entry(bridge, &ipu_bridges, list) {
> +		ipu_fwnode =3D software_node_fwnode(&bridge->ipu_hid_node);
> +		if (fwnode =3D=3D ipu_fwnode ||
> +		    (!IS_ERR_OR_NULL(fwnode) && fwnode->secondary =3D=3D ipu_fwnode))
> +			return bridge;
> +	}
> +
> +	return NULL;
> +}

[Severity: Medium]
Does storing bridges in a module-static ipu_bridges list break when
ipu-bridge is unloaded and reloaded?

ipu-bridge is a tristate module whose struct ipu_bridge and software
nodes are heap-allocated specifically so they survive module unload, as
noted in ipu_bridge_init().  When ipu-bridge.ko is unloaded, the static
list head is destroyed (leaving bridge->list dangling), and after reload
ipu_bridges starts empty so ipu_bridge_find() always returns NULL and
reattachment stops working.

Could the bridge instead be recovered from the surviving ipu_hid_node
software node on dev, or the module pinned while bridges are registered?

> +static void ipu_bridge_reattach_sensor(struct device *dev,
> +				       struct ipu_sensor *sensor)
> +{
> +	struct fwnode_handle *primary =3D acpi_fwnode_handle(sensor->adev);
> +	struct fwnode_handle *fwnode;
> +
> +	if (primary->secondary)
> +		return;
> +
> +	fwnode =3D software_node_fwnode(&sensor->swnodes[SWNODE_SENSOR_HID]);
> +	if (!fwnode)
> +		return;
> +
> +	/*
> +	 * As in ipu_bridge_connect_sensor(), only set the secondary pointer of
> +	 * the ACPI node, not the one of the software node. That way
> +	 * device_remove_software_node() leaves the software node alone when
> +	 * the sensor device is removed: it was not added to the device with
> +	 * device_add_software_node().
> +	 */
> +	primary->secondary =3D fwnode;
> +	dev_info(dev, "reattached fwnode to %s\n", acpi_dev_name(sensor->adev));
> +}

[Severity: Medium]
Can this plain read and write of primary->secondary race with
acpi_unbind_one() and lose the reattached software node?

ipu_bridge_reattach_sensor() holds only ipu_bridge_mutex, while
acpi_unbind_one() clears fn->secondary under physical_node_lock:

CPU0                              CPU1
acpi_unbind_one()                 ipu_bridge_reattach_sensor()
  lock(&adev->physical_node_lock)   if (primary->secondary)  /* NULL */
  set_primary_fwnode(dev, NULL)
    dev->fwnode =3D fn->secondary
                                    primary->secondary =3D fwnode
    fn->secondary =3D NULL            <-- reattached fwnode clobbered

The plain store also races with concurrent sensor deferred probing (for
example, ov02c10_probe() reading clock-frequency before
ov02c10_check_hwcfg()), which can see NULL on the first read and the
reattached node on the second.

> +static void ipu_bridge_reattach_ivsc(struct device *dev,
> +				     struct ipu_sensor *sensor)
> +{
> +	struct device *csi_dev;
> +
> +	if (!sensor->csi_dev)
> +		return;
> +
> +	/*
> +	 * Look the device up on its bus by name: when it is being probed, it
> +	 * is not yet on the list of children of its parent.
> +	 */
> +	csi_dev =3D bus_find_device_by_name(sensor->csi_dev->bus, NULL,
> +					  dev_name(sensor->csi_dev));
> +	if (!csi_dev)
> +		return;

[Severity: Medium]
Can sensor->csi_dev->bus become a stale pointer if mei.ko is unloaded
and reloaded?

mei_cl_bus_type is a module-static struct bus_type in mei.ko, and
mei_cl_bus_dev_alloc() assigns it without pinning the module.  If mei.ko
is unloaded and reloaded, mei_cl_bus_type is registered at a new address;
bus_find_device_by_name() -> bus_to_subsys() matches buses by pointer
identity, so it returns NULL, the software node is not reattached, and
mei_csi_probe() fails with -ENXIO until reboot.

> +	if (csi_dev =3D=3D sensor->csi_dev || dev_fwnode(csi_dev) ||
> +	    ACPI_COMPANION(csi_dev->parent) !=3D sensor->ivsc_adev) {
> +		put_device(csi_dev);
> +		return;
> +	}

[Severity: Medium]
Does this guard always skip Intel CVS devices?

ipu_bridge_get_ivsc_csi_dev() also populates sensor->csi_dev with Intel
CVS I2C or platform devices, where dev_fwnode(csi_dev) is the non-NULL
primary ACPI fwnode and the ACPI companion is on csi_dev itself rather
than csi_dev->parent.  Both checks therefore evaluate to true for a
re-created CVS device, so SWNODE_IVSC_HID is never reattached and
cvs_csi_parse_firmware() returns -EPROBE_DEFER indefinitely.

[Severity: Medium]
Can ACPI_COMPANION(csi_dev->parent) dereference a freed parent device
here?

bus_find_device_by_name() takes a reference on csi_dev, not on
csi_dev->parent.  When sensor->csi_dev is an I2C client (as on Intel CVS
platforms), i2c_new_client_device() does not hold a parent reference past
device_del(), so a concurrent i2c_del_adapter() can drop and free the
parent adapter before csi_dev->parent is read:

CPU0                              CPU1
                                  ipu_bridge_reattach_ivsc()
                                    csi_dev =3D bus_find_device_by_name(...)
i2c_del_adapter()
  i2c_deregister_clients()
    device_del(csi_dev)
      device_platform_notify_remove()
        set_primary_fwnode(csi_dev, NULL)
      kobject_del(&csi_dev->kobj)
      put_device(parent)
  device_unregister(&adap->dev)
  kfree(adap)
                                    dev_fwnode(csi_dev) /* NULL */
                                    ACPI_COMPANION(csi_dev->parent)
                                      <-- use-after-free

> +	put_device(sensor->csi_dev);
> +	sensor->csi_dev =3D csi_dev;
> +
> +	if (ipu_bridge_instantiate_ivsc(sensor))
> +		dev_warn(dev, "failed to reattach fwnode to %s\n",
> +			 dev_name(csi_dev));
> +	else
> +		dev_info(dev, "reattached fwnode to %s\n", dev_name(csi_dev));
> +}

[Severity: Medium]
Does calling ipu_bridge_instantiate_ivsc() here race with concurrent
device_add() or device_del() on csi_dev?

Because ipu_bridge_reattach() scans all sensors on any ipu_bridge_init()
call (such as another sensor's mei_csi_probe()), bus_find_device_by_name()
can return a csi_dev that is still being added or already being removed:

CPU0                              CPU1
device_del(csi_dev)               ipu_bridge_reattach_ivsc()
                                    csi_dev =3D bus_find_device_by_name(...)
                                    sensor->csi_dev =3D csi_dev
  bus_remove_device(csi_dev)
  device_platform_notify_remove()   set_secondary_fwnode(csi_dev, fwnode)
                                      <-- data race on csi_dev->fwnode

In addition to the data race on csi_dev->fwnode, this stores the dying
unregistered csi_dev in sensor->csi_dev.  A similar data race occurs
between bus_add_device() and bus_probe_device() in device_add(), which
reads dev->fwnode for fw_devlink_link_device() without ipu_bridge_mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228133212.2624=
89-1-h.kramer@ztmt.nl?part=3D1
