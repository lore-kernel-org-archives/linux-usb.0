Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563683;
	b=cDjmy1dVC5J2KV0307BR3BxNpx+hKqbGilQs779SAuigIfE9wxbu6L2l8LyRLE1fxpXa
	 XA2k+yaLl8q+BSOx30sGcY4ZJMTYn9ShAB7eB2q4oZBAIRyiOMNLA5/zJK5OYzN8LL3Fx
	 5X8cv//4R4G8g3k1Gmhg2XM62PuaVmKbQ5x0BezmfCLRJUzJCBj+IE7hlFSjAHrw12Ibz
	 K5d4z/c4kMQ/aLPxNzASR6cgCk9WmuofrDpBAbhoG9Q6XT0Zb1zecg5xOMzori92L5npF
	 ghdVkgNW+E75HikkqjIkPsaGR4wa0t5SeW3Iczr4/uqZBhvYYmzkDaJe9+vGT9ZYmTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cZ374HHI5nbrOBVGc2hBWlh6ieaWToQjTgNFGOYkqgc=;
	b=2oOXrKtjyFTOY1WwOa61XCKKHg9VPkVSNV+DEcQWQNdJPmi2LqKgNRgd5/SDlkIRogCP
	 Fi6YtmoSzkgS1KqeK4NhOVIKoqxJcEaW+GDeBfkRjvoGEoUrqW++Z91XtTZFVZmkgyCqr
	 +oWi6aej+E9HcF9sUU85Gl3m4NzbUbZvvW8KHcWrtx7U5WNkR1PNXmwlHNRWE0hh+lL3J
	 u1WzV2vRJgztv7rc4MCd24DeYsNysPZ45Wob37ZgTyxudQYdufUtY+ReIMDV9vrpeg1cx
	 dkhK9vV1/ZOmZkdyUP0US1HTWzBY8YFa/CVdPkkLBTDYIi/gP32+hZV647PhMQXGfrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIAY8TkE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B183606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 13:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIAY8TkE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5221F0093B;
	Sun,  6 Dec 2026 13:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796563682;
	bh=cZ374HHI5nbrOBVGc2hBWlh6ieaWToQjTgNFGOYkqgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TIAY8TkEtFT7CQQzCi2+CC4+xXkUuvxkfc7fduOIEtipSh5y5ZGkavmQQA4tc5uGm
	 8LfqbUBdjZPuxprRK54BawcHAKBjvDi0jBeJ9xl6FHu2x+fDB+m/eQbhxK0Xeu2Wz4
	 NLRRlPsF0nzQkwQY982mDT/CWs+MS3G2qwtEpFnSuC857jwFjvg5Z2brfR8SH+D1xX
	 sRQf5K/+23oGygLNaSO0UBw321joZHtYygYhSsNxvYUAm2cu5E1DzsQjC5JelQHhcV
	 OYz+/rth7Dg+RXepLjBCXoKP/biAkUFu3BVogn8o6M4E6b5ajKthf7K0fudIzqTomL
	 HeOn2w7Z9Px4g==
Message-ID: <sashiko-outbox-252444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_mass_storage: don't hold opts->lock
 across unregister_gadget_item()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206131609.1790879-1-zhangjiayi1014@gmail.com>
References: <20261206131609.1790879-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:28:02 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_mass_storage: inaccurate safety claims in commit
  message
--

commit 53974901190f58dc9df79e548a623ac762a8d4ba
Author: Jiayi Zhang <zhangjiayi1014@gmail.com>

usb: gadget: f_mass_storage: don't hold opts->lock across unregister_gadget=
_item()

This commit releases fsg_opts->lock around unregister_gadget_item() in
fsg_lun_drop() to avoid an ABBA deadlock with config_usb_cfg_link() and
config_usb_cfg_unlink() over fsg_opts->lock and gi->lock.

> Drop fsg_opts->lock across unregister_gadget_item(), as ffs_closed()
> does in f_fs, and take it again for the LUN removal. Nothing the lock
> protects changes in between: link and unlink only change refcnt, which
> is not read again, and the stall and num_buffers attributes refuse
> writes while the function is linked. The LUNs of this function cannot
> be created or removed meanwhile, because configfs_rmdir() holds the
> inode lock of the function directory and su_mutex, and the attributes
> of the LUN being removed already return -ENODEV. fsg_opts and the
> gadget stay allocated: the function directory cannot be removed while
> its inode is locked and it still has this LUN, and the gadget cannot be
> removed while it has the function.

[Severity: Low]
Are the two safety claims in this paragraph completely accurate?

While fsg_opts->lock is dropped, a concurrent config_usb_cfg_unlink() ->
usb_put_function() -> fsg_free() can decrement fsg_opts->refcnt to 0,
allowing fsg_opts_stall_store() and fsg_opts_num_buffers_store() to update
common->can_stall, common->fsg_num_buffers, and common->buffhds.

This remains safe because fsg_lun_drop() does not touch those fields, not
because writes are refused.

Also, once configfs_rmdir() sets frag->frag_dead, configfs attribute
operations in fs/configfs/file.c (__configfs_open_file(),
fill_read_buffer(), and flush_write_buffer()) return -ENOENT rather than
-ENODEV.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206131609.1790=
879-1-zhangjiayi1014@gmail.com?part=3D1
