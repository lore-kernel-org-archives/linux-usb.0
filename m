Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465734;
	b=Kuj4ujfck7e0pfPzoOCRrpymb+RsX8n0Yv8sJLBylt6KSc6i8B7ZBn4C+4G0xlWWMPxE
	 GgZWoX+jROobmj3bKDozcz2pfYNFYF5i+PciMQX4SAlFWY79VZB/yjMUrPt4Sqyt7yStq
	 HnQvGb2XvqhEV0nLNtdkMRiywjgw2PtVzov40+nX2p4h5DPgLtiGut4kVl7gKIe9VVGfW
	 jP2DtV8PkUm7JKsfmYWUYc5odzbBifI16GQxpT+xYqi30KDLvpmzDufP9yCVnMf1ac35k
	 3gupV9kiLpJGKDEKezm9oti0EC3NcTjYo6NhnqKCEpBre63iHVil2HIYV4DUhiufNbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mTXd1/K/JEJIUe1N3PwwTMQaZcNqRIXyLJernAS+kJM=;
	b=gWqcNESCppiIN2/nHVYBvGi2k5Piy8Q55eF7/kbQeeFtsKqU6R6P9sDoRBYZMX/NZWWr
	 Uyd0pIRRoV1ga4+0DaAFlKddHArdApGFpfLevIBw3WBZ6hHimlwWDYmnmFwuSXjtvORIN
	 MZE/UGX7UYboV9flMaedGcBtvFAq17DA3GL3e9THdZlJXFxF36AYsGwlZIPmswEnT0VqU
	 MI2RMbV1Mpqfnms2rZJPesEEgPyuKMa7r3RWSJA0KvPezwxzrxFMzrjcay+GDYSQgXy3t
	 qQt+NpFadsUZJ/u8B+2GqylU++1uO6aEpNz8ow8RdPI70yyFfXMJZaxTUZJJYAwYbbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiRiBuCa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCBA606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 13:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiRiBuCa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 798631F000D9;
	Mon, 28 Dec 2026 13:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798465734;
	bh=mTXd1/K/JEJIUe1N3PwwTMQaZcNqRIXyLJernAS+kJM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kiRiBuCa6FykyHGuEigcTDl40J2Zjlxz3of4QvJWIFQ7mG6ZF9QlHjLj9OaZxXe/7
	 gV/w6x2+6sDnT3SuQIbzIWbsADGkqFgiRBXBB/CJx3ChxoeuMNFTJk5cNCcGhz0zkV
	 gbsR5K9B1RPVCvDQiM2gFNYRq7I1xy7pS/0QGK13bXA94NpyfcKV8D7vXailCzBeOw
	 qKKqKQ2JtIef/Le+7A2jGSobk+tDf5lSRkVYOsCaI0K6CPXovQwP6U0T6PukPdbqUf
	 vhuZDF3cTfm+5wspLzgQnVKEyKB1XW53/99qXAykOiQLZOrgt6lBh0FnSPrk5Z3icu
	 pHf8Cq89HKuaQ==
Message-ID: <sashiko-outbox-290497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] media: ivsc: ace: Probe sensors again after
 switching the camera to host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hielke Kramer" <h.kramer@ztmt.nl>
Cc: linux-usb@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261228133212.262489-3-h.kramer@ztmt.nl>
References: <20261228133212.262489-1-h.kramer@ztmt.nl>
 <20261228133212.262489-3-h.kramer@ztmt.nl>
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
Date: Mon, 28 Dec 2026 13:48:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: ivsc: ace: unlocked ACPI companion UAF in
  mei_ace_reprobe_consumer()
--

commit 4db0b3a02953f1c1ca1585aac0ffe3775ec86b4a
Author: Hielke Kramer <h.kramer@ztmt.nl>

media: ivsc: ace: Probe sensors again after switching the camera to host

This commit walks the I2C bus in mei_ace_post_probe_work() and calls
device_attach() on devices whose ACPI _DEP lists the IVSC device, after
switching camera ownership to the host.

> diff --git a/drivers/media/pci/intel/ivsc/mei_ace.c b/drivers/media/pci/i=
ntel/ivsc/mei_ace.c
> index 45baa593f73ff..15bba0f74966f 100644
> --- a/drivers/media/pci/intel/ivsc/mei_ace.c
> +++ b/drivers/media/pci/intel/ivsc/mei_ace.c

[ ... ]

> @@ -432,6 +433,35 @@ static int mei_ace_setup_dev_link(struct mei_ace *ac=
e)
>  	return ret;
>  }
> =20
> +static int mei_ace_reprobe_consumer(struct device *dev, void *data)
> +{
> +	struct acpi_device *ivsc =3D data;
> +	struct acpi_device *adev =3D ACPI_COMPANION(dev);
> +
> +	if (adev && acpi_device_dep(adev->handle, ivsc->handle) &&
> +	    device_attach(dev) <=3D 0)
> +		dev_dbg(dev, "no driver bound after probing again\n");
> +
> +	return 0;
> +}

[Severity: Medium]
Can adev be freed before mei_ace_reprobe_consumer() passes adev->handle to
acpi_device_dep()?

bus_for_each_dev() pins dev, not its ACPI companion, and bus_remove_device()
calls non-blocking klist_del() rather than waiting for active iterators.
During dynamic ACPI device removal (such as unloading an SSDT overlay),
acpi_device_del_work_fn() can unbind and free adev concurrently:

CPU0 (system_wq)                    CPU1 (kacpi_hotplug_wq)
mei_ace_post_probe_work()           acpi_device_del_work_fn()
  bus_for_each_dev(&i2c_bus_type)     i2c_acpi_notify()
    mei_ace_reprobe_consumer(dev)       i2c_unregister_device()
      adev =3D ACPI_COMPANION(dev)          device_del()
                                            bus_remove_device()
                                              klist_del()
                                            acpi_unbind_one()
                                              acpi_dev_put(adev)
                                      acpi_device_del(adev)
                                      acpi_dev_put(adev) -> kfree(adev)
      acpi_device_dep(adev->handle, ...)  <-- use-after-free

In addition to the data race on dev->fwnode, this can read freed
struct acpi_device memory and pass a corrupted handle to acpi_device_dep().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228133212.2624=
89-1-h.kramer@ztmt.nl?part=3D2
