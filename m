Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668918;
	b=VB1SXoY6AhmguzWLqLv7rR62oA3zYYxGJ32RkZsO4k5ZJcCZLBuqkC22H4q3wZIH+ThN
	 xKjLh8jLK+ZUmPYkIKHInxSKSD12kx6TfHbILhCcGONJ0xeBpwkEnnVxgLvgzwUYMyGw+
	 KCS5y91TrsSfhrHl2Me+SYkAX12b7NhUG363XosnSY2M4MqmBaUB4UWNHoqosDB1f4tif
	 Iz8JfFU3xjboIZA9p3/cssxt4G3Iz3jNLLbNKa7RDqbTHsy8BaxgRZ6L/mXWT8CT7fcD3
	 7RvQLzxunLARKCEH/M9NA2yG1ju52vSu3682fVzL74QclpSyBcfzF6zUtxVSihDMHNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=U9LQWr7yRt15v2LPwJ/+Hz5ws84KvduFOBWusgVUnb4=;
	b=iUNoLC4ghLqTHHf4mdpPh0M8iIs+etIz9JhjWuSIIDvR/9f0sLr08Rh4Ad/oBlNnhCFn
	 EL5RHeh8gP0GGsbWiP1uEYRYkIJS0FEJZCOVH9GZdIl+7SBaedtvIP6kIlHmYBK6yEvFa
	 8m++JR9R0C82VpA1Xjly8w4aQDtMpQxFdBtgFuXjPZ1ufhUlr1ouPRNaOUhFfs0cBMkrO
	 pAupmymjlCg6giDkd+HN/4f6gPZ96MYK23BExCWJSsGhXEZICPt/uOwImT1SkNBZXKs+K
	 EFIHmKwIYv778Eg5ckqdNTJYlOsanHlr5gYjbCmst8PMeS7jo4jDjT3tVLXoVhP1Iug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVWohDOs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E213D606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 18:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVWohDOs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD03B1F00A10;
	Mon,  7 Dec 2026 18:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668917;
	bh=U9LQWr7yRt15v2LPwJ/+Hz5ws84KvduFOBWusgVUnb4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iVWohDOsD+dz9CDbCeAt+aLXtleUbJF29vkd84HQXegTvrna/ZP3Z532W5sQR7kOU
	 OW3DQlR92fsDzBRPNhdNbSEBWjXcoNyc/86x3h8l7goXmPns2+NchztMFG0oxhg0+2
	 85X1Wx1wOh8rrBX+LRQOvhY2wGKBISnwrAQ2IH08YBMU1rCxhYhw2NFWd76YEKH6bd
	 bHuxw+ouG0xWtrmx/i9O4kWB6HyHQm5QW9Wu/vlo2ARUZIthO+Go9thXBBrhtvd7uN
	 nZFtOh9fZEcYBrWKCbrdsEX902te2BrfvM7QPo5xrj5t4CnvUijJ1mmXCAwkdZ8mjG
	 KZKbNBicWBaDQ==
Message-ID: <sashiko-outbox-254761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: xhci: Fix runtime PM usage counter leak in port
 bandwidth debugfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yiwei Lin" <s921975628@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207172010.59643-1-s921975628@gmail.com>
References: <20261207172010.59643-1-s921975628@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:41:57 +0000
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
- [Low] usb: xhci: missing Fixes trailer for commit 59d50e53e070
--

commit 178f4a56ab94d76a7aa57787bcbde9e739cb142c
Author: Yiwei Lin <s921975628@gmail.com>

> usb: xhci: Fix runtime PM usage counter leak in port bandwidth debugfs
>
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
>
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

[Severity: Low]
This fixes a runtime PM usage counter leak in xhci_port_bw_show().
Should this include a Fixes tag?

  Fixes: 59d50e53e070 ("usb: xhci: Add debugfs support for xHCI port bandwi=
dth")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207172010.5964=
3-1-s921975628@gmail.com?part=3D1
