Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867517;
	b=5pp5B7YJ2KEirBGUl88gtTrQDV9wsgOPKzkCeCiuCq7qUEgMSSZEsA6tzBn58gm4A2EI
	 FjPPtkAHWm5KpvMtwi/EASliIRohSwE0XAAqNhviSwwPQkBjt4ld7p6XJQKGVNhpPga/V
	 MdEHs3MdsjGyebTKlGLd+c582iu4aPzHH0oZFsLb8S3A8XypS+pM5LA1+fBoDhdaKEIG3
	 +lPO90ICBcHJ+LsS9darMEED1W4PRN7C2BmpJMK5iD0RvNRv0IKY45og+vvQ1kCzG8obF
	 NftnFROEGgw+CDYKWIHNDvntR4gjKSwfmxiHJgTzpHeMnRYJ0AOd4Vbr7WFwOUNujpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lQzyJfR+QybTgHFXDKmTWkdSIVGwznvgDGpPPA2pvdU=;
	b=cF2G5hYKvZjBbLZ00oqMgE04EOEINDWn6Au2Uy4wcJlWdcPEaAcGL3QWzpB4lE8yfAdE
	 T8Q/WzKk/CFRUQLUD2BXcBkCuqSpF8IuD6C8yYx36WaN1Fvm1f2uVFSUbD4kjW3u6BSv8
	 a8hIE6KP0VX63U/lGSKTTQIAd9kscvEDlIN/cLb58lKX6jCFsbCAK4ff+5OvMg6PDLjBy
	 6932K6//u3STTpKq34BlAUqQs4CtEjAzORqky5edsgQomXBLgSFnu9iUzFePPjYlvp+ZK
	 hh3aux+pbl89FSww50bx9niIocHH62Zc5qYp1x4uDR3CSDvF4zmldYMtN+5gPnKuE4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3SOZa1s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E61606A31F
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 05:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3SOZa1s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE2A1F000C4;
	Sat,  2 Jan 2027 05:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798867516;
	bh=lQzyJfR+QybTgHFXDKmTWkdSIVGwznvgDGpPPA2pvdU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J3SOZa1s9WUIfoGzk6uQ/ZZ1ljilc4hg1wiwR3hhvu+WiAr8XoUJgTsAv0qDavf56
	 g0OJdq0UlJzfiHXkOEFglqL5BX5So0TGDUM92k+fDPUXQ/ieygfKEKWC26++pGmLfl
	 nuIZGq2tqXJ3r5aRqTRWa+qrEcv++i3spGD2vShs32M0arCjhsKMtks+jpEZEhDze0
	 puZAVHsv8zoWx7hlajm+cbe9mtL8kmey9RxzkK+LiCxDqs+eaowCud3sJ9hg5yrA6N
	 Ass0g1otf47CKlh52MW8DfZC+4tw+x4SpxHG72fLuc5/crVTlltoJq7QfWLj4XBEsY
	 KDYp+RQon4i4A==
Message-ID: <sashiko-outbox-295197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] USB: core: add smp_mb__after_atomic() in
 usb_hcd_submit_urb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179886691773.2755348.4640259036010710359@otcaix.iscas.ac.cn>
References: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>
 <aca14c4b-de69-4c21-8452-a45bb6728041@rowland.harvard.edu>
 <179886691773.2755348.4640259036010710359@otcaix.iscas.ac.cn>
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
Date: Sat, 02 Jan 2027 05:25:16 +0000

> usb_hcd_submit_urb() increments urb->use_count with atomic_inc() and
> later checks atomic_read(&urb->reject) in usb_hcd_link_urb_to_ep().
> There are no full memory barriers between the atomic_inc() and the
> atomic_read(), so on ARM64 and RISC-V the increment can be reordered
> past the load.
>=20
> usb_poison_urb() and usb_kill_urb() both execute
> atomic_inc(&urb->reject); smp_mb__after_atomic(); and then check
> atomic_read(&urb->use_count) =3D=3D 0 on wait_event()'s fast path. Without
> the matching barrier after atomic_inc(&urb->use_count), either routine
> can observe use_count =3D=3D 0 and return while the URB is still linked a=
nd
> active, breaking its idle-on-return contract and risking UAF.
>=20
> Add smp_mb__after_atomic() immediately after atomic_inc(&urb->use_count)
> in usb_hcd_submit_urb(), matching the existing barriers on the submit
> error path, __usb_hcd_giveback_urb(), usb_kill_urb(), and
> usb_poison_urb().
>=20
> Fixes: 9a9bf406df3c ("USB: separate out endpoint queue management and DMA=
 mapping routines")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179886691773.275534=
8.4640259036010710359@otcaix.iscas.ac.cn?part=3D1
