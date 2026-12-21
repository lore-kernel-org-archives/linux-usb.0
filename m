Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879644;
	b=b9oEwCVuuNGX8J615PUeywyznkrK6HF4ylg+YchqSrRK10sQMb/JQIGV3bYJPRgD0v9a
	 gzLvTBfsq4oXb6ILhj3KRDWH4oZsuB9JPE6lmnfnsvxwiXuTPrE+Lf4TM7nDIBfbv8pD3
	 JvHPH6++4GPJ4wUVv91ScC9QiGNtEJCgBNDZLBPkMMm/IfFcIhzyqWmwajwQ6FvTpbx/w
	 g0iWyGjKgIOD15UMz1dD4oq2635P7FGoZaq+NL9Tv98+z2bdCooQktZANOI9/b4KhYMrn
	 /VYmWgOhdlxACIjw+3IBbGfsxUJeTNLyB0vuh/fHYCHHsEFYBkCNyhH0ZE3S5k2Sdgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kG2e2ZJzKweAJ6dlpB/GXfXn9Dvs0RSeDWzZht/lDjg=;
	b=oiHXIgxt2yVtMhkspKafOn6wuOgzPP4RYm25FL0sVc6nwcoZhcg7du9TqiuT4ZcgjZeX
	 e8QsEf5uQXd7DBJNTdMiQpRwR7vsJ8HIlU26+7aG5ni0/zVCkz3zIZjNvAXeSlsEoFsps
	 O6BsVMRuxakZh6tcJAG+Vaai/buNcH+3a9g7o9amBcmcLfzz7d4XxpNqV09LEAh7hOnDv
	 9IYV7RAOsU8ghgS1s306RcPsfxC2FsErM6RbYQqu3CeyrOqvdMbfj0yUNFFCkOnSwATfB
	 h+6SHcBCbNJ2N0RR4u6lNA8xfnJ4YmInUTXg12bVlhI1+BIq1u6R3QRf5oi+aBIptWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZPxgmLw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DC5606AB1D
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZPxgmLw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80A631F000DE;
	Mon, 21 Dec 2026 19:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879643;
	bh=kG2e2ZJzKweAJ6dlpB/GXfXn9Dvs0RSeDWzZht/lDjg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bZPxgmLwhXiJxW6GLnMHng5THz/XR2F7J8BwRjypd4ZGtZmXfMNiOPFBl0lcDWIpD
	 GzDG+BPrP5Lg/fm3lF3azNDB5oiAvFVVx1TOaXQofhCPwHcFKKmQKLSrP4NvZd1XHB
	 vTTz8piBZTwbzk7wTFd4SgDVfO4s2zWj4RjbIgDmF2rVWIIMwo4UiWOoNrjt2wDIBY
	 ozBoa1lvYCmCIVFiZrxrOfF4E5/pHgjHizZJ5q3AR+3DVSZifFOQBLSfIN5B6kyHmm
	 DadHSXEx7VzAU3NVRNmP4Sr1Zu8HTrwR+YabIy2loujvM8IVo1t9kOeE+0fbxoVQkW
	 aZWTHXhxOvDzw==
Message-ID: <sashiko-outbox-282658@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] thunderbolt: Stop waiting on a path
 pending bit that never clears
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-674-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-674-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:00:43 +0000

> From: Fan Ye <fy15309206903@gmail.com>
>=20
> [ Upstream commit ae35035da9dace0557ae61f4d4b8e7b720735954 ]
>=20
> __tb_path_deactivate_hop() waits up to 500 ms for a hop's pending bit to
> read back clear. On an ASMedia ASM4242 host router the host interface
> adapter latches it once enough frames have gone through the DMA ring and
> never clears it again: the teardown finds it already set, seconds after
> the last frame and with the path still up. USB4 v2 table 8-23 has the
> field read only and zero unless packets belonging to the path are waiting
> to be dequeued, so the wait is right and this adapter is not.
>=20
> Make the wait a per-adapter length and quirk those routers to zero, which
> leaves the loop reading the bit exactly once. A hop that does drain still
> says so on that read, and one that does not answers -ETIMEDOUT without
> burning the timeout: bringing the interface down takes 6 ms where it took
> 506.
>=20
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Fan Ye <fy15309206903@gmail.com>
> Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-674-sashal@kernel.org?part=3D1
