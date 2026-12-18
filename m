Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593651;
	b=cPSbsHCHfOFU55hjrN/0vWsVic3L+pO4jYLgJaF6qzQHNDxVE4pGb9OfqPnQq3d9BUt1
	 bB9ytPB2wsKkFSy2wBJpk1BO+vE3pUoyCSoQ5IU8DXglravyPOsFzi6Ktr/O9ogOfXdxm
	 O+N01cQgBpCBOV9U0A+bYpP2/gGygCI7Q6AnLCbgLqRf+U9JfI6WIFhYazSHke4tfYn8G
	 KdS8N/qfvBpZabkKyAyhZDxmrZZmR8XKambljOAE92zRdg8LJWOlCmyTN5BDw5R24rzaG
	 EvQflRIMGApNPlNPLAKgsOKKWVGtkselZX29eMWhLRYacHUvIlJHmi+492ZoVjZ4nGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1TEHNSE7EsY5+2dIWGlJfRjr4Pc0mAa7D7kGadTMirw=;
	b=MvRkIYMMV45Kvov3HhffFhvvurT3MDfADC3uUlRWK7k2a3o72hfUWwfZl5NVtEGso675
	 +KtJdW+JTPqKnRavSGc7jaTpCx05TYZZT/e7kILmVUXS50MLx/Peg1HDp1/qPMm25DD1B
	 rSLfjqluKoefkaVJcuBqSPwU+BNitR7BbEGl7KhXJjLhljboObWL8e2x7kUcMxdekJNz0
	 l6+r/OKTIyYsO6EIHVJnYVQE5Owm9f39W4LKjtgd624qVeEnyj2NOrKI4DqesjVvGuLRB
	 VKgDQuTUwd16muAnKf8Lpc8FCbMRPVfQihb5PisavEANImI1KuHVz9Dfdeph+Q/QVdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLBr6mld;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C441606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLBr6mld
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D4351F000D9;
	Fri, 18 Dec 2026 11:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593651;
	bh=1TEHNSE7EsY5+2dIWGlJfRjr4Pc0mAa7D7kGadTMirw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YLBr6mldw+ZB9yMCl72/grGyzlio5ZjwppfHPrKsnbYQDpc2EsATiDOwfn/lUcY7q
	 bX/iRPW0/m28pQVXMJ9rOsEZzkxgO8eNGIZFYQmmE5z7zGQzIu55XougDNjfzrhIS1
	 oevgQboV4NdxUVFds99HNY5s7E1a5WPZqciYq7F8K0VIOY/54ybXU4UO8zqMyNpsu5
	 ys9TZKNqKx7NmrXR80B4z55NyHx7WBSSvfQsq2IwxNz0XyjkigntvH4OPn6OsjzCNk
	 cMAGRsv8OL1Ea4l3kqehStKzJuMgCEDg+XwieyY8K2MChriJIGSS493Js5QukyDQlB
	 nspKDhe41nIAQ==
Message-ID: <sashiko-outbox-277452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] usb: core: sysfs: return -ERESTARTSYS when
 device lock is interrupted
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiva kumar Martalu Gachanti" <shivakumarmar@chromium.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218112838.3341286-1-shivakumarmar@chromium.org>
References: <20261218112838.3341286-1-shivakumarmar@chromium.org>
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
Date: Fri, 18 Dec 2026 11:34:10 +0000

> USB sysfs attribute callbacks that acquire the device lock via
> usb_lock_device_interruptible() or device_lock_interruptible()
> currently return -EINTR when interrupted.
>=20
> When a userspace process (such as usbguard-daemon) is blocked waiting
> for the device lock while another thread (such as hub_event()) holds
> it, entering suspend freezes userspace and interrupts
> mutex_lock_interruptible(). Returning -EINTR prevents the kernel from
> restarting the syscall after resume, causing userspace to fail with
> EINTR instead of transparently retrying on thaw.
>=20
> Return -ERESTARTSYS so interrupted sysfs reads and writes can be
> restarted automatically on resume (or converted to -EINTR on syscall
> exit if an un-restarted user signal is pending).
>=20
> Fixes: 7dd9cba5bb90 ("usb: sysfs: make locking interruptible")
> Fixes: 4e0197fbb0ee ("usb: core: sysfs: add lock to bos_descriptors_read(=
)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218112838.3341=
286-1-shivakumarmar@chromium.org?part=3D1
