Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006475;
	b=gcdyP2EZfPCh9HcfdsIedvQv2EC9r7RmSb+mJLpimoxq7lH+O+yhcn1IskcZh1H8S2q9
	 FBjWqO76qtUpMBqL5TJ+BqDoeWkqlC1qLGFBnSwo3jzxrA8hfIhas8Zccatwr68/XQr8C
	 DgNZGq2VVATP2QV8nlmynrFzgZmC0eQg1BqfsxcChOD4czV1TT6L892Lq3gQEj+fOfXUP
	 WsX2F5Gbi8qAqHxHdIlIHM0hGl9W0njHIDRNd1fTPL7YcwkNM95lbpe4J0Y7Qg2GLJ2ts
	 UNllIz4zt7f9cbD1vAMorm5m9hevI8XBwt9p03nFLHcXat09d7z065f04bnjT45Yeog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6DD+9RwVEWG5YYAcXn8zX1vhw1IviEqxVrH2AsP412E=;
	b=vY295yFYtuQKa48GM8wdxjxnvOWh7S88Ldi/nPvorMQFHKgYGFEkOUAmomUpcYIou3d7
	 VXTcIW6LjKrXyvUUe8BawZUr3MtZTvI3iG1Ii+FoNgJRen7XZloCRL6SI3j3lMgV6aNyd
	 Eaw3qYUpPuPD2tms6SI23SX00tzA0QtlUqjBg3XpEVoPGE6esc3DXOD3bdtsBSUfOr+Wi
	 bSRU3AO8lyHDny1XpKV2fXHNjaHv34/TxDJ730lfWZwyX8XsCg+znnp3tQWkHnW/V9msq
	 ETmo+piLrerNL6e2HyBRUVSe/w5vxZo2/64BrBVSjZacRZNhlThk14xwvHnJ4DRSKyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xv14loZa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D4E606A68D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xv14loZa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0AB91F0156A;
	Fri, 11 Dec 2026 16:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006475;
	bh=6DD+9RwVEWG5YYAcXn8zX1vhw1IviEqxVrH2AsP412E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xv14loZatLeq2SJRa8lCD2vmPeFbb3Kp0N1wYgw5M8fC+/PVB6ueFUiUW1wKjD30w
	 0hGq4XfE0ShJc2M2KbNNeug7qHiwAUkBwRb3W2YAnXtytkcGcNihwAYhkV/fTxV/yr
	 hu8KO+05K8c3pgNktMyrb+xDmymm24OUGm11EqMkk+PdPf8zmINvTQM5Y0uSeM2ZET
	 FhtrooK3YfwkV5C5pOo3gO1XG+YnEXMqgfxahA+3ddmT+Tgh3CRWcbqMRDIcDoYtlr
	 7IYtt7L43nTis0OaJ2DCYSCp1SHYRh7seYg9L34OEPBe/zCkpPjbyX/dsnlVlLb0tD
	 fMMKwaJXLdC0A==
Message-ID: <sashiko-outbox-263950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/12] xhci: increase xhci_handshake() poll interval to
 reduce timeout overrun
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathias Nyman" <mathias.nyman@linux.intel.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211160854.1094953-12-mathias.nyman@linux.intel.com>
References: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
 <20261211160854.1094953-12-mathias.nyman@linux.intel.com>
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
Date: Fri, 11 Dec 2026 16:27:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] xhci: missing Fixes trailer for commit 7349a69cf312
--

commit e9675a38b944f82af668953d4cb2faebfc52ebf9
Author: Henry Tseng <henrytseng@qnap.com>

> xhci: increase xhci_handshake() poll interval to reduce timeout overrun
>
> xhci_handshake() polls the register with readl_poll_timeout_atomic()
> and a 1 us delay. Commit f7fac17ca925 ("xhci: Convert xhci_handshake()
> to use readl_poll_timeout_atomic()") moved it to this helper, which at
> the time computed its deadline with ktime_get(). Commit 7349a69cf312
> ("iopoll: Do not use timekeeping in read_poll_timeout_atomic()") then
> replaced that deadline with one counted from the delays, which does not
> include the time spent in readl().
>
> On an AMD Raven USB 3.1 xHCI (1022:15e0), the 5 s command ring abort
> handshake in xhci_abort_cmd_ring() returned -ETIMEDOUT 15.41 s later:
>
>   [  194.053352] xhci_hcd 0000:0c:00.3: Abort command ring
>   [  209.463335] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring=
: -110
>
> Increase the delay to 10 us, so that it is larger than the time the
> read takes. With this change the same handshake returned -ETIMEDOUT
> 6.05 s later:
>
>   [  228.874047] xhci_hcd 0000:0c:00.3: Abort command ring
>   [  234.925506] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring=
: -110
>
> Suggested-by: Michal Pecio <michal.pecio@gmail.com>
> Signed-off-by: Henry Tseng <henrytseng@qnap.com>
> Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>

[Severity: Low]
This fixes a timeout overrun regression introduced when
read_poll_timeout_atomic() stopped using ktime_get().  Should this
include a Fixes tag for traceability and stable backport selection:

  Fixes: 7349a69cf312 ("iopoll: Do not use timekeeping in read_poll_timeout=
_atomic()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211160854.1094=
953-1-mathias.nyman@linux.intel.com?part=3D11
