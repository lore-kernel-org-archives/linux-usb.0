Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933126;
	b=MwgUPVRwL5LexrGXj7tkyyKeZH/cuApyr1rBM06v1LSk4d26iHwuWwu1LNcfQaYkheS8
	 3of0pyCBm/0N67+MqguMy2lUAIuuqzJh+CoxBP8Yof52VxPB+mJjM1gMepmpdd4G9Ev2P
	 ury+ndHMYrElJh5yV9Zs2+P6uGp4b8BFwjQrdnO2Z25NAjEAP31Hy+uxCanzdmUURjjjz
	 gxzBS2ods6zfOFEGlJWuLWMh6POztu64cDY1oJNt2ftrxLyDpCfS0K/JqeCerxbsUpZPg
	 2Ib8VEz4Uj6SR7ETwahdYqbZWvE8JXiGO8gE98uSAHK5whZv7wOy0wA4pCSrZJT5m9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933126;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vr4ni0ObMaB1s2HpGL3ZxFdOL3q0gIPoF2esfpbiHZ0=;
	b=m62C0da3+Ou7S0OHcEqp5hz+vFZVYlFr1i6hmpF9hBOay1kizrvuBy6iDXY1lxOagW0+
	 RHxz/uk+L4Pt/SbmUQO6QRU82ahnpHPw9+3CRaVy91LWLpp6ofcy9HEeYexN2TOzbhH3s
	 uFzsgZhWOqotJmF+g1eQM+sToVWUPO4xOKP58pn2CizYmk0du/kVVqKV2LbekQAJXRjGq
	 s+U24AnH1V3u75DoN6vI7RhnlS+6ega18KY+ViMF2do87QynEYnbI0n3q0dC5XSCQj/wS
	 l5Eh1pEiSicgMRxzIcAk2223AeOL4hRTsYWrYA9ujraruFXe5F2+OfoTD/ehBCbJSIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WJit2/xl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7983606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJit2/xl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F22C1F000D9;
	Tue, 22 Dec 2026 09:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933126;
	bh=vr4ni0ObMaB1s2HpGL3ZxFdOL3q0gIPoF2esfpbiHZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WJit2/xlVmYVo9C4EHDq1OzwfPFXKRi37/etf3JOY8zImDKyuN/stfGTDVjSHGrj0
	 AkB3QRIOQZM9hqyxijsOymmqzrsnXED/K42QgIyNhr/y1Gn/rFMTzB7UVEw0kG9CcP
	 7+w+Otfq0UKSsTBQvwPcvxjeMTvot5JwkC7Q4jcBaYVcdQL+IorO4T3wv7P/Qn6IrY
	 xtpfYNCEpwPyvoF0KohicVrifzPpqWQ2v3jjhWTz+ujIgAVSJNamclDvPRSWBgPnzQ
	 kycd2Ml4v88+aL8bkODgL8rAJLFLqF4HnLCfPPTW1X130O+2+LWitdOf04UTKVY0wL
	 ARVH3kikizAmA==
Message-ID: <sashiko-outbox-284101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: hd3ss3220: use str_enable_disable() for
 VBUS errors
Reply-To: sashiko-reviews@lists.linux.dev
To: raoxu <raoxu@uniontech.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <D64E6507FFFB093B+20261222094427.1937608-1-raoxu@uniontech.com>
References: <D64E6507FFFB093B+20261222094427.1937608-1-raoxu@uniontech.com>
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
Date: Tue, 22 Dec 2026 09:52:05 +0000

> From: Xu Rao <raoxu@uniontech.com>
>=20
> Replace the open-coded ternary in the VBUS regulator error message
> with str_enable_disable(), as used by other Type-C drivers. The helper
> selects the same operation name for both values of on, so the log
> output and regulator handling remain unchanged.
>=20
> Suggested-by: kernel test robot <lkp@intel.com>
> Suggested-by: Julia Lawall <julia.lawall@inria.fr>
> Signed-off-by: Xu Rao <raoxu@uniontech.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/D64E6507FFFB093B+20=
261222094427.1937608-1-raoxu@uniontech.com?part=3D1
