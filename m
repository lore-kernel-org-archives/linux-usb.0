Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064868;
	b=yavDSfhL4eRWDWtHJFuERe5vLoIyFW81PHprhqhvWu9DIaXCJAhtzXghPObdvVHjBerf
	 URYOcmvctGye/0kC/7uw1yrrFE8HpC4B5SFv4nJClLS47cCKPy9+bEhYu8L8e6awyy/7h
	 RVPd8HAnkA3LJZCv6qia40301Q27scx8YTNotRC19Pqv1wF0cBroveQoAwR4IbuVPxVBn
	 jNv5V6nNMWQekkFwK+d7e3QUIwBsagO88sopOXr2cye8eIe5hetWLP73dP0IKUmCsqfXh
	 fanOhzs8/dgB+9GBXH1Bi+4QJcvNpkqiNcKL9uherp7mYc2cGFWGcrAckoLb78S+Cgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KSSK1fYb5J28vSHpZb7H3SmFMR1vot+q4bEcj+Pay/g=;
	b=EvbnPl3Iufo/E6XFbWzTGHdBJHzd9+C2IQXH+vTZSazmWGDAjjtU6QUHnCctMcZe0FV3
	 wHAU6wA1npHsnR2l6Eq+4rhX1Jc+BapKHiVz0RFn6KtwONFFQR/kz+Xb8LU6MmW6NQf83
	 9wLW5lbj1943JByWIYzgmD2CJNJAGEVL8Hbi1OAwEElZjeAwe052r1O8CAtpGvJCdRF88
	 uO8fYRyxiQ9t+FKgaNQ6L6gfULi9S1oZSYj8JSDPtshc54Oop6TJcFZwKta5vudAUnzd1
	 cJA3ucgNt9M2oDByWy1avEH5x8VFTSOWuFJl0A6Scr3kICHMwnguXHXNLrBsfF6kPHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kr9A0e3x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17D2606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kr9A0e3x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725201F01562;
	Sat, 12 Dec 2026 08:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064867;
	bh=KSSK1fYb5J28vSHpZb7H3SmFMR1vot+q4bEcj+Pay/g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kr9A0e3x34KpvcEyU0nTS8Rlwm1RaR+RMQYBCuX7WCvscC6hwSC7R96jDAp+wCZLQ
	 EFVBWL4qQ2jHABxRDM4dwJR9QKVP6CWMrGxqEBbPlIG12ayOGMF+jmXvB/NosELevW
	 CSshr9aq6k2EB9RoDimuEqva3imAREIhGAaAQdcQnEq3Fz5QAto3tiKwUAxsbrw4iT
	 OeflwfifIXlbwEz7CurYZhAfzzOQwrKd61KzSLRzyNYAIWwuAfb7/s3CDOKkt0uwg/
	 8HAD/Nitoy4I1wucQ1yCUEjA0M3D8cXZWaRYBq5ctcnQwjOYvl1cN6aDx20IFMIYcH
	 GXcqse2Ktpm1g==
Message-ID: <sashiko-outbox-265235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: gadget: f_tcm: don't hold tpg_instances_lock
 across configfs_depend_item_unlocked()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>, linux-usb@vger.kernel.org
In-Reply-To: <20261212081443.2018773-1-listout@listout.xyz>
References: <20261212060950.1928521-1-listout@listout.xyz>
 <20261212081443.2018773-1-listout@listout.xyz>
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
Date: Sat, 12 Dec 2026 08:41:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: configfs: misleading locking doc on
  usb_gadget_depend_item()
--

commit 5bee9c525d089bbddf3104b8f365a5b1af8b3fa1
Author: Brahmajit Das <listout@listout.xyz>

usb: gadget: f_tcm: don't hold tpg_instances_lock across configfs_depend_it=
em_unlocked()

This commit drops tpg_instances_lock before taking a configfs dependency in
usbg_make_tpg(), and adds usb_gadget_depend_item() to pin a gadget item via
the usb_gadget subsystem instead of walking parent pointers.

> diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
> index 568b2a0a6df81..b14d726c8affc 100644
> --- a/drivers/usb/gadget/configfs.c
> +++ b/drivers/usb/gadget/configfs.c
> @@ -2091,6 +2091,26 @@ void unregister_gadget_item(struct config_item *it=
em)
>  }
>  EXPORT_SYMBOL_GPL(unregister_gadget_item);
> =20
> +/**
> + * usb_gadget_depend_item - take a configfs dependency on a gadget item
> + * @item: item in the usb_gadget configfs subsystem
> + *
> + * For use by other configfs subsystems that need to pin an item of the
> + * usb_gadget subsystem, e.g. a function instance. Unlike
> + * configfs_depend_item_unlocked(), this does not dereference @item's
> + * parents, so it may be called while @item is concurrently being remove=
d,
> + * as long as the caller holds a reference on @item; it then fails with
> + * -ENOENT. Must not be called with the configfs root inode lock held.
> + * Release the dependency with configfs_undepend_item().
> + *
> + * Return: 0 on success, negative errno on failure.
> + */
> +int usb_gadget_depend_item(struct config_item *item)
> +{
> +	return configfs_depend_item(&gadget_subsys, item);
> +}
> +EXPORT_SYMBOL_GPL(usb_gadget_depend_item);

[Severity: Low]
Is the locking note in this kernel-doc too narrow for
configfs_depend_item()?

The comment advertises usb_gadget_depend_item() for other configfs
subsystems and only forbids holding the configfs root inode lock, while
configfs_depend_item() in fs/configfs/dir.c explicitly warns not to call
it from a configfs callback because it takes inode_lock() on the root.

A caller in a configfs callback holding a configfs directory inode lock,
frag_sem (as in an attribute store), or a subsystem su_mutex will hit
recursive locking or a lock-order inversion with configfs_rmdir().

Documenting that this helper may sleep and must not be called from configfs
callbacks or while holding configfs inode locks, frag_sem, or su_mutex
would match configfs_depend_item()'s actual contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212081443.2018=
773-1-listout@listout.xyz?part=3D1
