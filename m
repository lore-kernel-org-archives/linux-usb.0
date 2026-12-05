Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796461100;
	b=vBM0hj3Givla/qKneotMjqjDWfVIJYC6DZ6kLT7P9+OOpk/x0lhdmkURPSgekEm/9PnG
	 k70oTUMfcVvygtXNdPDoaWdzSzilvL9fAAt1UV57BKzB8G3a6NpeGqluWMRvjV56nuf98
	 XdGji3h9LQtKnWuDICaZa3aRrvT+4+i5tQx424MhWs1h24ggag78BurgYaeICxOct61+a
	 2B/ZI+Cxj10FjxseeS84T0WQ773tYKtcMUf8ExoYyCvi/WJ2gQGI3rKjnIO6Wsj8dxpQB
	 Hq6Hde9HdFxB35o+h+X56/xmbyMlaHvi2nT4zMUTgQoxcB7h9golMui3EsOYuMiT2mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796461100;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Acq502WexTs9nGviYkGHhYs+Ss/IK9u0X3DAEqLcGCg=;
	b=dUZoAaeE2byEg7y946iRfvxXshw1JNZ6rrgZl26/zK1ioC50OSANjWHO9T0crqeGm5VW
	 aaOvJtU9LUZ07SHDswIDOmL69uqxUUQDT4/+ghg99dhxC8YcURsUByTeD/jasv3VOq8K0
	 iqBoXlW9zxwgUGxu1TcDOx4X9CokIvICIqj+9yoHwPP41MR62cKf5udzVZlY6EzRuZVAx
	 Fy/dDUIJvBIwMIt5WMfgfAMQi+UXrOqiTez3lzm196tyxzJMltrkvYuy7iqa5Zqt9PrZF
	 AKP5owHXmUvVN5IP8L0/4tjpqI0jk17W2XuScd6QgtveuZ/XuNVi1xYawaIuWt1XQRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsI9ciUb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BEF606A322
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 08:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsI9ciUb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9CE71F0092B;
	Sat,  5 Dec 2026 08:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796461100;
	bh=Acq502WexTs9nGviYkGHhYs+Ss/IK9u0X3DAEqLcGCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XsI9ciUbYlkIwq5+n9MkFXgRBGf5PrX2D5li+nPoOePdsJeIrLxm6pfpUqRZl1Sea
	 r7jVAvqiG7TUOWKP6TUrCCgm9Iqk3UCLJ+R2TswL5y/LeY8BetofFveBaxc8awRxG8
	 6qA/7DKP4aJcHYK39povIHS6Otsc+039luThh8UJmrW1hlKgImEHrV5RHw27xsdjVf
	 FsoZL8WD1r3DNBFOSGRoCLJh6dU437FBOLk6kypVxJArEslCc1nn1QzohnrDkZMH/Q
	 HMVoweafsg8fVF0uhNhkV/IftcGqAQk0cW10fPQ8qpiQyPhwtvKuscezN1JLLNpSaq
	 Q+kbp+nYzu70Q==
Message-ID: <sashiko-outbox-251331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/14] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chunfeng Yun" <chunfeng.yun@mediatek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 08:58:19 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 14-patch series:

- Patches 2, 7, 8, 10, and 12: no issues found.
- Patch 1 ("thunderbolt: Fix error handling and unwind paths in..."): 1
  potential issue (1 Low)
- Patch 3 ("thunderbolt: Internalize non-MSI-X interrupt request..."): 1
  potential issue (1 Medium)
- Patch 4 ("thunderbolt: Encapsulate router device type checks i..."): 1
  potential issue (1 Low)
- Patch 5 ("thunderbolt: Move rpm_complete bus walk to domain.c"): 2
  potential issues (2 Low)
- Patch 6 ("thunderbolt: Consolidate domain and NHI teardown int..."): 1
  potential issue (1 Medium)
- Patch 9 ("thunderbolt: Make PCIe NHI support opt-in"): 3 potential
  issues (1 High, 1 Medium, 1 Low)
- Patch 11 ("thunderbolt: Add platform NHI driver"): 5 potential issues
  (2 High, 2 Medium, 1 Low)
- Patch 13 ("thunderbolt: Decouple the waiting time of TB_PORT_UN..."):
  1 potential issue (1 Medium)
- Patch 14 ("thunderbolt: Drop WARN_ON() in tb_disconnect_pci()"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3-6,
9, 11, 13, and 14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205083342.4009=
278-1-chunfeng.yun@mediatek.com
