Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643372;
	b=zPFhBZgEGaReM7VVd6uahUkS8LfOUKJ6VJ2wDbv3Xw/qlksdfzqtq3OP4s+mUhR0f/Tu
	 cJaWNa2w7LfHtTrj4zH8IahMCOUUgDqGeSmky5/u8T8yJulKtO0UpENgax74vSfCEIO8B
	 gOUGdrJYLiCCSOb5HOrZ2+FuUnYueSUgvPHmesA+fgA3mCcd90/xbMqn3cfAwhU+wSnmP
	 WHK+HqC1ArIl4vBRO2ez8jonQaoo6HGTjYl8Teq5MRTSX/TDCQht+Ixl0GjiHkEX5bEWE
	 XV7jTtfku7MAysyoiFQfEpxUWk0sOKPx71DNuKFA3qLSyJnWTSgPjSDhoyUNX1CugSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643372;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BomdMy763C83dNdNOvGtIuvhE712rql37wh/mGOTTSY=;
	b=J2qBsgB7s9W4Bq8xHV2HCYk5gZwqHgCoU+pW3mIxZUtzMCGhQNhy7T225bf+HzffBITg
	 ISNI4+SN4vYXes+ciYwzrnED444m2c0XwnkaCueaUecRC/9zSZN9L4DmuhWnTj4KWI3BY
	 61/n7ggRsf2rAnOV9dxCOCGmmx1Xxb7lStIu9EKbVy1AVZwYRiQ7zzu03TDs3dU7kTsGC
	 32qmVrqjXWWOAxPPwNHfB0iFiq1P27AOUmcqA3t/RQ/7LHgfDvaTHwF7RTtC5Y426gInh
	 WofJwg5vr+92e/AsY+jQ71+4PCdpig9GUlqscGRMjfw1FiUdM45sv2S1EBzad8jKAMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXNXTP8N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94153606A687
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 15:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXNXTP8N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CF9E1F000DA;
	Wed, 30 Dec 2026 15:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643372;
	bh=BomdMy763C83dNdNOvGtIuvhE712rql37wh/mGOTTSY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bXNXTP8NicJQpHhHLQtN3N2ADpz3Od+AwINF2ayuV27YFvymS//p2GlNze7IAXzfT
	 oWQ+uszxFpZ9KKHIL7wOb09ujIv+UQiSPblsViTs46K/lY2IvMntk9vu2imawWyrM4
	 F0IRKJ+YPeB8g5A3lIJ66nfBVfqPScss9ppsrQAlAKVGl9ekuuzwytn7GvJ/H1l8VG
	 M8u8OY9KJu/oryWlwqbJ5SnALiyKyR6WfUvZ8llOkRZXu/6PTiQazi7QWzwv54BAAc
	 ZmqUieCLAyjXTW3eMm5mgH7wvyZ5NtrLMje2Ft4wH2p7hdASVSYZFECL6Fn7FQS6dp
	 epXao7tIC2FVw==
Message-ID: <sashiko-outbox-292971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: idmouse: skip image validation after failed
 readout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanye Ma" <yuanye.ma20@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230150312.70417-1-yuanye.ma20@gmail.com>
References: <20261230150312.70417-1-yuanye.ma20@gmail.com>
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
Date: Wed, 30 Dec 2026 15:09:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] USB: idmouse: missing Fixes trailer for commit 4244f72436ab
--

commit e642e1413d807252b00fadc730c17dab60f96cf6
Author: Yuanye Ma <yuanye.ma20@gmail.com>

> USB: idmouse: skip image validation after failed readout
>
> idmouse_create_image() breaks out of its bulk read loop when a transfer
> fails or a signal is pending, leaving most of bulk_in_buffer
> uninitialized. The image validation that follows runs regardless and
> reads the border bytes of the incomplete buffer, which is a use of
> uninitialized memory.
>
> Only validate the image when the readout completed, and otherwise fall
> through to the device reset with the error preserved. This also gives
> userspace the proper errno instead of a possibly bogus -EAGAIN.
>
> Reported-by: syzbot+eb269880649b099d5a49@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Deb269880649b099d5a49
> Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>

[Severity: Low]
This fixes the bulk-read error and signal fallthrough into image border
validation in idmouse_create_image().  Should this include:

  Fixes: 4244f72436ab ("[PATCH] USB: upgrade of the idmouse driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230150312.7041=
7-1-yuanye.ma20@gmail.com?part=3D1
