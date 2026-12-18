Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585043;
	b=qrkTDQ1pNP5DSdfmla62JSVUmvjwFOukd9YXZzElv05gTm62N/fl+7ErBGNeOHedQEtC
	 fSZac+KiP4jxMzlSBpAEXW4sFVKgB/7tkhyKdOGH54kAJRBHxFaFfRSp5+2/H3xMfJHvE
	 6c6bNEfesfLdjw9smBMLCA8ijYt5P4ZXOtZ3wcxsstFH0F7jPWYmQm0LaAZhEqHOWeh50
	 sWXozQwrVrzi5cfPpkI2KmsRyJuvkiQfT5JZAqirUCwSZwSCBs0DKjm/6bC2t9M93QZNw
	 nMVPEQSoKG52v3GPOWZfioPDMGCilnp8tZydZLyWuamTw7dFw3PcNq3wOPY6DZ77Zsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I62evRSZZq1Sb4Ip/HylIUda6ZdocqHAU3TYYXA5eJs=;
	b=PTNNKa+s4MJVkgeNkFlPXkkdRlDaYLHxU4u5yKTTKGUOJ1xFuX0Oqtz8tq9OcTGKPXEZ
	 y8QwTeh5OsIjWi/iJ4or0t84jMKUxCDtJKJ7u5/XVUFw9YKhkG/7Rtwc1XsnmHwZCQ0oR
	 eVETu0Bn0/EEQuWzRmgKkcef9o+O+RY32bp+geUaJBMeVcB8ua9Jj+zo0SalqKs1LyUFr
	 sV3iHCsmDb4vd1+hkMMYoPFUFTNz9vO8y3c7tPPCmvm1Xf4pJsxxY37ilHy1+A2cteDk7
	 5jNKo1jFaZv2xtkS8K2Exhub6Ls11UTTh4jFP4YECbphIFPkOggOt0FTkBLPpY7E0rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtPnD8PW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2CC606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtPnD8PW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1641E1F000D9;
	Fri, 18 Dec 2026 09:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585043;
	bh=I62evRSZZq1Sb4Ip/HylIUda6ZdocqHAU3TYYXA5eJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gtPnD8PWjg6HnQtDiLiwcdDLYZWb7L8QD/XyZSJNWwzcerCSC7hKdyvF3Nr0Zly3Z
	 FeXY3XGAI85Q6/KJoqtZjeOCOQavaKxjlWT/fUCluGdhZHm4C6nrG/pGWRKYcSW8aX
	 wkiGjIvVfio198Rn+vrPAP72BZkNTpZsQEGgm1iVEHXeqbaM3aKv5KbTPwo81byE1Y
	 shQ5hhmLeCY3UNdMNQcFJFE8B/Euv/BRr3NryrM5IBYaGTXxSYYtw2N4pu+UThiB0v
	 6N2svoiVzpNL62kGKMJziGuBC8xcN5oENXKIkOvdV5CBP8ZoMvHLI1Mebw+0EI3CHF
	 nu4ioc2KzM5aQ==
Message-ID: <sashiko-outbox-277114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] usb: don't build of_usb_get_phy_mode() into
 every DT kernel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ricardo Ribalda" <ribalda@chromium.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-usb-common-v2-0-d8265afd3cfc@chromium.org>
References: <20261218-usb-common-v2-0-d8265afd3cfc@chromium.org>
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
Date: Fri, 18 Dec 2026 09:10:42 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-usb-common=
-v2-0-d8265afd3cfc@chromium.org
