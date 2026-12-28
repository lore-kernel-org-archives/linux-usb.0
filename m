Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459028;
	b=U1U1TTG/w+1tHcirBu5zzff5utP7Sa5JuO86uoX0/SwzSom30C+nkwEzITOkBCojuiGz
	 WHyn0ELElOfUhWgk5debQj7+b8JAY+GT0bRXNR2z/xn5Bp2ipywVVk5jS4rnGPjBe+6XV
	 oKtRQpE4qAHmi93Max4vjHa5duJ2Irq2behUNNPdz/l/r7sYoOWOC9a+4jszkwq7941ZW
	 VIiZJIftjKJ5XNTs/wfLTkL0U+MSTLgg43Ygv8UOp5SR1DxS1Kq+NCDFzDFOdiWMXFt4P
	 7mwtcTm5HkxHF6gPq0OSJQt8F5Vr4u3ta+GM5tAd6CLqaGVm2edID+YxiOkBLlyzKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7NQbZF5E8b7bB3tMsLEqxWaVHCoO0Dxi9vWdS+jBjcI=;
	b=bHNBNNozyKk/oF2DsWjhyOZrJRGt0H4bIggm/YkrzECN/KQdj912PAQd6Fs8mgKGV/k6
	 L9CAlN/XkR6R2Oquvvj2Zy+ekMPdq5PJVHB+FCVBzZHPqDbc4EDKIfKDPyclD4jYI/Lyw
	 m7ypd+zzwCRWfbhk8I3eAo5MGPFnKBkaB8CfEpH3BO3zdG9iXY9n8KDljEJOmckMCqHDl
	 DqenhIT0j4nwEzvNUGMIYLoTyqcxDmw3Yx3SeSv0kJYk3Iewy/o5u6ayycY6DaQKeNWGG
	 z2ysYUlFaCq5hLFs9f5iUvehF6fmAGW5Pviqz7RudkqF/BqFMNcFAUNvSeJXW56nbgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFO2Muxk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6DB606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 11:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFO2Muxk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 826261F000D9;
	Mon, 28 Dec 2026 11:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459028;
	bh=7NQbZF5E8b7bB3tMsLEqxWaVHCoO0Dxi9vWdS+jBjcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OFO2MuxkPuldyYyJesz9m/eX14RyFRsu7K3zrBFUo+I7maFZhuOk44DpuzyCp9ZXC
	 PjKtVaxWDj7YpOMOXvqIr82CtW+QXlXymgFgFyedxM/8fS3iOBomwYHAdygyqQ/DUm
	 JjOp85h2ZVKowfItco5LTKwN+ouR2c6IOUcjMLqwks4lWCaaW6ogNNZ74uRaEjzBdv
	 Mv3WZUUqNqNgr2nIj6lDIq1wGkqyUJPMFMHSLlfu/OeZHfwDZokkfYhNIn+Z0MOi9P
	 fQLbe/VGfcn7KkVFXHba8aHCs6AHN+uGEwLNTHepQXOb5RNqOlqdmzWXDZHEwBTJNV
	 5aiZ6i3JUnc7w==
Message-ID: <sashiko-outbox-290344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 0/5] usb: gadget: gadgetfs: fix ep0 request lifetime
 and control races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
References: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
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
Date: Mon, 28 Dec 2026 11:57:08 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2, 4, and 5: no issues found.
- Patch 1 ("usb: gadget: gadgetfs: fix ep0 request lifetime on u..."): 3
  potential issues (1 High, 2 Medium)
- Patch 3 ("usb: gadget: gadgetfs: NAK new setups while ep0 buff..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-gadgetfs-e=
p0-v13-0-f8b718b57bc1@gmail.com
