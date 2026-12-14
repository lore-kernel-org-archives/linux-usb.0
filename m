Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245258;
	b=q+yvdhixA26MtB59hIJrR94MYFiT69B/ALFcmMv3oN5I8iX1r7a6Jx32VRplT5tiqNyU
	 rSca1vnTDif0C8nDV1yUb0EtukALEd8yd4fLkUYcOc2UPRy4kh+XRRNO75rkE20VVLZCG
	 qrthTA2EOBIj/3gpRKPIkEhlGQunvsx+v44xW9AzPMef9qZIDG+HQXkJB63Ok3Soy+faZ
	 slBIBpGdczl0UvIo6yjLkyk1LEfQhD6in016YkF8GLd1ff9rb7o0k6f3U16KleGuVIaq5
	 /WEy7zXjCZxKfOlXNHKwicRS/RXJiSzSAfnL8wZp3Qm01CyIuF1q4SKdjdzKSZV+ykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mh0/G7yv8HOZhnRQRnAhLaS3RK63OAF4PDC1+OwQ9NU=;
	b=sRUnq5FlpQcRhMy9s7qQf/g8STFvE1Ib7VouMnpJNs0GsQuF05lbrkNZNDqfqdCJFhBR
	 aIfRY6NUKO6c7OK0gxmfx6rBwE5Rzuzr0W0h9xOVybV8edXAGJcZb3LyfO68RipEM43E9
	 B0frzT2A74W9wQUpIadtWbkhZEwtQa94SxHmdylu1NvtOy6SplV/1Ov5D8LUQRygPnIaa
	 8PYMxPiwkiFOfu07HKiHcC6ParpmOmg3hvqNib0X2g7cQ7wAimN2ZbJ/ywsFZQuylkClz
	 DGL++dMPMPluDVluBAmHFSTRWV46nHwGv7TueHf/VOtAprmIMZRSRUXCq7xCwMGOcUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3xXeana;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5483606A6BA
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 10:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3xXeana
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB2571F01563;
	Mon, 14 Dec 2026 10:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245258;
	bh=mh0/G7yv8HOZhnRQRnAhLaS3RK63OAF4PDC1+OwQ9NU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q3xXeanaV/6d96Z2aPxM+DJugT61YUKZGZeghhStize689KV8WiUp7/2dm6qJuWN0
	 qBw6N2/XX/Yd+/QbBnL/Lxb0tJzsQGjFkq+0wio0CyeSytBH9YLx5cTzaHC6piP4ID
	 g4eUyzKFCRK0istIx6kd34ud1CY9NMXKavs3BsiGt7rvYDFXYB/0O8wE5kbJDZG0VJ
	 hnpKd3UXmTZ4U3fWbNG2wEQYSFmbvynzS3EAcqpGMgn+A39jSyKMLlVpbCQLVJV0ui
	 zaSHfYBjepxvaF/CiwdsA7L71BeWZZcmxQNm7mTCYM1a/eDPLseduvsZyPCxZjuY6w
	 3gMGvn8+Xrvyw==
Message-ID: <sashiko-outbox-268330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: configfs: unbind before dropping
 strings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoli Zhang" <26031212468@stu.xidian.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214103216.3153075-1-26031212468@stu.xidian.edu.cn>
References: <20261214103216.3153075-1-26031212468@stu.xidian.edu.cn>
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
Date: Mon, 14 Dec 2026 10:47:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadget: configfs: UAF of gadget_info in gadgets_drop()
  after UDC removal
- [Low] usb: gadget: configfs: missing Fixes trailer on syzbot UAF bug
  fix
--

commit 20b13df1a04ef8f3fdd4c6737efa4ce1660feecb
Author: Haoli Zhang <26031212468@stu.xidian.edu.cn>

usb: gadget: configfs: unbind before dropping strings

This commit stores configfs gadget strings in fixed-size arrays, adds
bind_lock and a bound flag to serialize bind and unbind callbacks with
configfs list updates, and unbinds active gadgets before dropping configfs
entries.

[Severity: Low]
This is a bug fix for a syzbot-reported use-after-free when configfs string
groups are dropped while attached to a gadget.  Should the commit message
include:

  Fixes: 88af8bbe4ef7 ("usb: gadget: the start of the configfs interface")

and optionally for the arbitrary string descriptor path in
gadget_language_string_drop():

  Fixes: 15a7cf8caabe ("usb: gadget: configfs: Support arbitrary string des=
criptors")

[Severity: High]
In drivers/usb/gadget/configfs.c, can configfs_unbind_gadget() (line 274)
and config_usb_cfg_unlink() (line 517) leave a freed gadget_info registered
on gadget_bus_type when a gadget is removed after dynamic UDC removal?

When a UDC is removed dynamically, configfs_composite_unbind() sets
gi->bound to false while gi->composite.gadget_driver.udc_name remains
non-NULL and gi->composite.gadget_driver.driver stays registered on
gadget_bus_type.  Previously, config_usb_cfg_unlink() checked udc_name and
unconditionally called unregister_gadget(gi), which guaranteed the driver
was unregistered before userspace could remove the gadget root directory.

With configfs_unbind_gadget() skipping unregister_gadget(gi) whenever
gi->bound is false, userspace can unlink all functions, remove all configs,
strings, and functions, and rmdir the gadget directory without writing an
empty string to UDC first.  gadgets_drop() (line 2190) only calls
config_item_put(item), so gadget_info_attr_release() (line 417) frees
driver.name, function, and gi while leaking udc_name and leaving the freed
device_driver registered on gadget_bus_type.  Any later usb_add_gadget() or
sysfs access under /sys/bus/gadget/drivers/ will then hit a use-after-free.

Calling unregister_gadget(gi) under gi->lock in gadgets_drop() before
config_item_put(item) would avoid freeing a still-registered driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214103216.3153=
075-1-26031212468@stu.xidian.edu.cn?part=3D1
