Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661955;
	b=eJ4pdpcTVIZf7vCo39KCoGjkAHnLf/vU6yIYUzHZu8Nhrbm/C6FsRSzPuchgfZzITifG
	 bU5CYPHy7OXUqCfxQ9ZCC7tZbSY6NYvflwjwOuUKa9blTHhwQ4Uf6gmHjGHhbnXhJWCgh
	 TBL2xu2p0eOCNIFgGXXCwxi42bvCksn4E+Gk5hMVT4qoKsdmNCMq2Ru79RqrfWrNWoq9B
	 ukbdQoSgPD0/tItJuTaqlohbetu7JdkAdBanJA+kJQ9W5K4xCpwSD0sLYwG2v+ov2anQ/
	 YZF+e8lp4xSbp6bgLrrwTivnjlMUKrGVvlCZBMcDYCkCA8D1W/UnZEwVJHkAG3vzSog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661955;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q8Ag+X2YJzCeyHf23CXrmUNHFntNcYR7pRoSdhYEobs=;
	b=g6Uz4NGAtnPASRS+JsbUROzqUdnPscYVDeFNWMAcyx0fMy8zAgS+pS7tEVz4PFAOPWJY
	 AKZvQOOqTWOYVRzHZK+QlLGK86BQoVI4L2rpkPoMo18DeCdrhu39m20wkTQxv5Vk8+vTJ
	 jp2nzcV0zDKacqk1KPBfK3zs/GWDHZITphfsahXw6BEIJnblx5jXDT/6mKS9NjMAKXzft
	 jUfpUeyj9PaQAz16wq+TGjs4oMv5A1At1j0FZZCPA10dy68QKvnOCx+p6rNHV+GPBBt0B
	 /t6QTrhZH3JYCoRMqUUJNLYcK2I0CWVE8ZehxPBeyKRaAMPMYeTGqEQRw53fG37NBkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InSVwOBL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7984B606A32D
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InSVwOBL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC54C1F000D9;
	Sat, 19 Dec 2026 06:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661955;
	bh=q8Ag+X2YJzCeyHf23CXrmUNHFntNcYR7pRoSdhYEobs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=InSVwOBL76eI586uqvwhQuHMwKuoEKsNqr4CJBzfwEpz+KkILPOtMDwW7xGQo0+iR
	 IEgMROI4GMgSOzeZhl0QmqYf8LZxV4ca2FzrNef+fKE2ch6TBi7vxjvs90i9E11EPJ
	 W+dkSZm4ZNOI01xzpCyk94hIU14LtWUlZgfsXbsssTvIEuOMDM3FNwovdY8freai9y
	 w3NqukM4Cs7EFWeOJ00KEkyCNhESKT97Gc2v0usy4gTVIir8OBHMZxWZe3SmsgM7ib
	 4f8b3NQP8nsU/ovppVEWmjm9Ql9mETFGJkav0VVYRoE5rIJw//fUtSfcUv92C32wrO
	 KGwq6bcrXcyQg==
Message-ID: <sashiko-outbox-279110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/7] usb: xhci: Add platform hooks around the host
 controller reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261219062115.3928958-10-rdbabiera@google.com>
References: <20261219062115.3928958-9-rdbabiera@google.com>
 <20261219062115.3928958-10-rdbabiera@google.com>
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
Date: Sat, 19 Dec 2026 06:32:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: xhci: unflushed posted CMD_RESET write before
  xhci_reset_asserted()
--

commit 1035bf87e2299849834dfcfc7faed3c017c34b28
Author: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

usb: xhci: Add platform hooks around the host controller reset

This commit adds optional reset_prepare, reset_asserted, and reset_done
platform hooks around USBCMD.HCRST in xhci_reset(), and wires them up for
xhci-plat drivers via xhci_plat_priv.

> diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
> index 6a2716de0f1b6..3e954b961bbd9 100644
> --- a/drivers/usb/host/xhci.c
> +++ b/drivers/usb/host/xhci.c
> @@ -198,11 +198,15 @@ int xhci_reset(struct xhci_hcd *xhci, u64 timeout_u=
s)
>  		return -EBUSY;
>  	}
> =20
> +	xhci_reset_prepare(xhci);
> +
>  	xhci_dbg_trace(xhci, trace_xhci_dbg_init, "// Reset the HC");
>  	command =3D readl(&xhci->op_regs->command);
>  	command |=3D CMD_RESET;
>  	writel(command, &xhci->op_regs->command);
> =20
> +	xhci_reset_asserted(xhci);

[Severity: Medium]
Does writel(command, &xhci->op_regs->command) need a readback flush before
calling xhci_reset_asserted()?

On buses with posted writes (such as arm64 Device-nGnRE mappings used by
xhci-plat, where writel() has no post-write barrier), delays or writes to a
separate phy or clock block in reset_asserted() are not ordered after
CMD_RESET reaches the controller.

That can shorten the post-reset settle window or let phy clock restoration
overtake the reset write, defeating hardware workarounds that rely on
reset_asserted() running after reset is asserted.

On non-Intel hosts (since XHCI_INTEL_HOST needs a 1 ms delay before reading
HC registers), a dummy readl(&xhci->op_regs->command) when reset_asserted
is set would flush the posted write, matching xhci_enable_interrupter().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219062115.3928=
958-9-rdbabiera@google.com?part=3D1
