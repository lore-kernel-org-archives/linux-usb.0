Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253923;
	b=l4O6bBwIu2x0g+qr0hNU/qkakWHPXXAbRo+SQU2uGTwzt1IJU6a4+I46UbIh7SpxMvWH
	 gPs09wqRAg/MrXm4dYykjh2odOwCewx/rNMExitzCX+m5Bg5gOIe/tmw9QcNCCKXy26v7
	 GVOyarQhN3aLA+oC0zHunL+EgahARuzXUM8YMlD4krADUPjUc2Iu7BLwiSYrmc+iFmvZj
	 mWx0QI4kGpiPfv+0hb+MUCPFNkyoVVvzfCuawORcHlSZmz74r0jyQEuX4cxZAIu3dF05v
	 7ndHKVHYOyOjvVlHzINtxokmVCLdmO9Y/vs5Y/43lX+W9KVh6iuDGNRgluvFv71Wocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a1AQqcbJzMEOTKK7T//CDutCFLPcA9EKW79CPIkaJGo=;
	b=pjRHUcUGp2e2MyjdSAy3ahYHd8CR7vf9zafwgrnUZMjYoqWT2WMzCvjIPnrpbCkhl/nC
	 WQ39cs7iDRbdzt90lYKMHPAkCXj9kF9Ls/54ipogEJQO2rp8k3lH/rCmRy+y00wuoabZ3
	 mvlIuiZ4u8i0XjSMLyjeHubdb0/pWeIcHq2NxLZc7oe/iIax0CwjBT7+n/+3/qeNi01yj
	 Q5T+qRS0NyWlGjICxRDa7mzhcPgFCn47neheKcVY6CWV713WmlBufeATIvYgGTCfLeHf2
	 QFQM5zzrTvw19W7/h4Q8k4WpHzoseA6tGir5t2Wl2c3l/XzSRfc2P0rUo2wclgt51/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgsUb2+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E659E606A329
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 13:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgsUb2+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648D51F00936;
	Mon, 14 Dec 2026 13:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253922;
	bh=a1AQqcbJzMEOTKK7T//CDutCFLPcA9EKW79CPIkaJGo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dgsUb2+jCPlpIYoUFX/eaS9wt0MxIAhkBx0x+7h5Bl6/zmNsXlf6BLMnDUEhiI0wW
	 +d3w5FKZzUMUsxpVRtFz82Mpq8xiWzOaVr0EGYgr1EyougeMGS/vbpBqgecPd43vCz
	 SrJoHRBxqeolXrU1BwKRU+xnzgAJSfsSTTZCCFjUoKZ2fB/zVHEtbXtl1LLgPqEKBy
	 Brs9NCkAzngv1ASWEBfpoi3Bovx+kFoW32AdanLJVim1M70hvFkALA8y6cW9dPDJkI
	 cA1r/fDX6W44xNQBJXemtUInLh7BxnMgJ6bJ8Ldqc53BnMV0vUxPqKlXFxwB8qh25u
	 Xl6L9K7Am0Atg==
Message-ID: <sashiko-outbox-268559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usbip: vhci: validate ISO responses before updating
 URB frames
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongjin Lee" <contact@marulee.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <7ccbd919dc5e0d24a80668d021598fe6ba091c56.1797253098.git.contact@marulee.dev>
References: <20261213195808.1844-1-contact@marulee.dev>
 <7ccbd919dc5e0d24a80668d021598fe6ba091c56.1797253098.git.contact@marulee.dev>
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
Date: Mon, 14 Dec 2026 13:12:01 +0000

> A USB/IP server controls the ISO descriptors in RET_SUBMIT. An
> out-of-range frame offset can make an ISO consumer read outside its
> transfer buffer. Checking offset plus actual_length only after copying
> the peer's descriptors into the URB is insufficient: it leaves a
> changed frame length in a successful completion and can expose unsafe
> per-frame values to callbacks on an error completion.
>=20
> For VHCI ISO IN and OUT, check returned descriptors against the submitted
> offset and length, each frame's requested range, the transfer buffer,
> and the reply total before changing any URB frame. Reject a changed
> layout or an excessive actual_length. On a receive error, clear each
> frame's actual_length and set its status to -EPROTO before giveback.
>=20
> The server also controls number_of_packets. usbip_pack_ret_submit()
> stores a smaller count in the URB and replaces a negative or larger
> [ ... ]
> Link: https://lore.kernel.org/stable/20260329131810.522006-1-sebasjosue84=
@gmail.com/
> Link: https://lore.kernel.org/linux-usb/179705376184.2692759.183141327709=
48104007@proton.me/
> Link: https://lore.kernel.org/linux-usb/sashiko-outbox-267210@kernel.org/
> Link: https://lore.kernel.org/linux-usb/sashiko-outbox-268481@kernel.org/
> Signed-off-by: Yongjin Lee <contact@marulee.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/7ccbd919dc5e0d24a80=
668d021598fe6ba091c56.1797253098.git.contact@marulee.dev?part=3D1
