Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228962;
	b=Y4tcSSojUdED0XuxoT1UpRQtMavvK4rRJ8OU4acVqH0NqtL8rYFVSVxeh16BbJRv8HWN
	 3iSD9PmuHsuKTfBdNRaECZ9/0dIJ7sTaP2iP6hym/kuoTY9HXifzyoNmLUJbHVz872/oj
	 7Kkmf0Xy9PJK1193OstTcBUanqCREsbCob2Wxn0eXz/UeFVlyZCgE4t4kC8eK0cE4z432
	 hUUAUaxu8o0J7LadvWZWzmK4web/5Ic2WnHjCGolh/SQddCZdoSCRMukEavJ7hdXIpxpi
	 i2Uy4Ji+3YO+PDPsJ2LHJPIt/Vfcy0BeEvAMeGqHfmwmMkpShkKWDJnHf754kZdpJVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RjbsXoP78mavBjZNlrvIZ+4tMHglHE/EQzbfUE4gnq8=;
	b=FxaIcdCCytjDalgdjGRc4p9CiJ1/ro7T775aOAoeviEttabKpexHxONqkWDB9n4ZaDtB
	 HsxjfGrQ/cRXnJa6Th3Wf0Bf7LQ2E89O6f+9kp5wIqwnOEDMUTdRC0StktkU9XBK6jmDH
	 97604Y7Pahhi64zyjoUwmxqjjTJgTlsU+AwLEthLurg2ZhJFvwBKyqUpWdpyNwsz5Lotr
	 zvbNWXoQ9y3JeTUQo6mYmIJF3uOv3ebTd5h0A5LWOTHtocaMYDJj/ErwzFVqz/BWr+w/l
	 5o0geOMYxdZK1tH0LuJVcx3Gs7eeFn88x+evJz8QOORUR4WEdqm940ts56r8Z51Bv+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6HdDtuz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60C8606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 06:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F6HdDtuz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F0C61F00936;
	Mon, 14 Dec 2026 06:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797228962;
	bh=RjbsXoP78mavBjZNlrvIZ+4tMHglHE/EQzbfUE4gnq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F6HdDtuzajlS10eBhCGNyzxgJPI6kJgjhzcyLvLwYf9wivQreJMpa1gunyd2m2lbn
	 d3pNXwqKc65h9+aihiAaDgsOLPkoyfSvPTwrfHe5uX508uKQuHz7cBDBycryYvBGig
	 kufaIPhp80QzBfcdkyMSQYAzOy/ZDCkAV+SPX0+md7EvKxI81RsZJPYU+Efqx4YXff
	 vZgZ2tx3A7cPw5QNwUfkv/5lSIgV70BdhWGEk6TBxPiySyViXxnoPL6Lot7kOG4e6n
	 119SmclsSwOW/fP/SZH48UNG50I5gKKc24OdRz6kaREFaPMVZ+WSAKuzImqGtOVuAy
	 z9h81C2gxyMtw==
Message-ID: <sashiko-outbox-267896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: net2280: remove sysfs file before
 unmapping registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_DBD88F0D640F9895CE89A80EF6320F73DC06@qq.com>
References: <tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com>
 <2f6395fa-e9dd-4c30-8066-68c10b3b2477@rowland.harvard.edu>
 <tencent_DBD88F0D640F9895CE89A80EF6320F73DC06@qq.com>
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
Date: Mon, 14 Dec 2026 06:16:02 +0000

> With CONFIG_USB_GADGET_DEBUG_FILES enabled, net2280_remove() unmaps
> the controller registers before removing the registers sysfs file.
> A concurrent registers_show() can therefore read from unmapped MMIO.
> The callback takes dev->lock, but net2280_remove() does not hold
> that lock across iounmap().
>=20
> This can cause a page fault in registers_show(), as observed on x86:
>=20
> BUG: unable to handle page fault for address: ffffc90001a0002c
> Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> RIP: 0010:registers_show+0xa5/0x8c0 [net2280]
> Call Trace:
>  dev_attr_show+0x4d/0xc0
>  sysfs_kf_seq_show+0x159/0x280
>  kernfs_seq_show+0xc7/0x100
>  seq_read_iter+0x34e/0xa00
>=20
> The sysfs file is the last resource created by net2280_probe(), just
> before usb_add_gadget(). Remove it immediately after usb_del_gadget()
> so teardown reverses registration order and active reads finish while
> the registers are still mapped. The same cleanup runs from done when
> usb_add_gadget() fails.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_DBD88F0D640=
F9895CE89A80EF6320F73DC06@qq.com?part=3D1
