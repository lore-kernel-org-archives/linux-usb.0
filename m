Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874866;
	b=aSVHhUGOjUUc9sXvntiYE5YZbdDVyGzjNB07tx2IskKVJcuY10jlA3JevXr2OPhUZWO1
	 qUDjPCbH0wJVj80GMF2DWtYbsU0aZHXsVstiJvyfP0iVkU+CGTRMnvp8piNolSxQi9+nz
	 5RwIZysNYp63QIWMtBxmIPrXpAhpmp56uzhuKdQNDoR1iX9XBr4pi4EQKCf/QKS+rO9eD
	 dkemMhj1g4f0WfP8KyEdG2F5bRXlPCfcJh01TJyD2GgkssPpWF/QJYqXN2dtvzbOP2z6m
	 D33IrE8iKwDQDm+N8OpTbad60zW81G6nHc2OpDEUvl1sm68RpdMmDSFU0pHllEnfMag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874866;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RrR/Jh42UJyklFAni8RJSJzPNPg6FfjVtl63RxLAgOc=;
	b=dWpfToJzRQ100T4g1Xkj/T/zG3siHLR6DqfXp1XgLgKKcGACbzppg0opP1AZZDNbFtJ8
	 bumxVo8sZBFp1xNtOsyuyqrvDyR/cXA55a/wnrSVDog18NVGLlLRCDQc2pY+Egpun30bH
	 YoVCW83LZIHFEtATyZfIqBMHzNHX6ey/Aff96hXLt7kyMGF1Rm/lYsF3e+jcdn8JAvRLe
	 Q3pBjnCn1nKkZsewqpaCItFU1a52343Mb0ufAxpQnF7bsbCsC7+CTvmE3ZnKAoef6Bsda
	 TljDrWdXA4LXQFj7I2Wtxacj3mWpvWFFYPMOZs5HBDEz59KoODV8/pd8jBVtm0W5QHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O9ujU/9W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACC360BE4F8
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 17:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9ujU/9W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85ABA1F008B5;
	Mon, 21 Dec 2026 17:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874866;
	bh=RrR/Jh42UJyklFAni8RJSJzPNPg6FfjVtl63RxLAgOc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O9ujU/9W52f2oTJsjQAAOyCgVoDHvyvDqOCJu9KmwqhulNn5+o91lQdS7oIiCfvaa
	 lCGPgTI1ECwXpr4cWMjPgwJYvSGtjCV2E0DyzTd0OWqTjP0E5Fd0n2lIP2Sp1YR+Y+
	 Wmh7nS9DNGFlr4UdczCHyLEyslAxcesYrbF0j1Z9aSX6I2sxr0nhVpmjjzUtQEJOCE
	 HtC0/CKFn0nQQEsy9D1CZGjwqRBP1zho0SHJExWDPckmCPz2MQRnC+seb8t+8eQhJD
	 J3CkpTyoC/URAIs1ySgDoAP3zr1kWJwla8SUE3IKiA2Yl5UFmqKj6X1BtRmwT6LdET
	 Yx5vveA/j8zGw==
Message-ID: <sashiko-outbox-282166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] usb: xhci: Unlock for command abort
 polling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-148-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-148-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:41:06 +0000

> From: Michal Pecio <michal.pecio@gmail.com>
>=20
> [ Upstream commit bbb013bc73bd32d95d2aa3f130db323336759c2a ]
>=20
> xhci_abort_cmd_ring() requests abort, waits for the CRR bit to clear,
> drops xhci->lock and waits for the Command Ring Stopped event.
>=20
> The CRR wait timeout is 5 seconds as suggested by xHCI 4.6.1.2, which
> means that if the xHC fails to complete the operation at all, we poll
> with the lock held and IRQs disabled for several seconds. If any other
> CPU tries to acquire the lock, it will spin likewise. IRQs get delays,
> drivers log errors, tasks freeze, it's a mess.
>=20
> So drop the lock earlier, before waiting for the CRR bit. It should be
> safe - the sole caller sets cmd_ring_state to CMD_RING_STATE_ABORTED
> [ ... ]
> Signed-off-by: Michal Pecio <michal.pecio@gmail.com>
> Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
> Link: https://patch.msgid.link/20261009151624.618967-3-mathias.nyman@linu=
x.intel.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-148-sashal@kernel.org?part=3D1
