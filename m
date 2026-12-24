Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112692;
	b=ufqhJ6JT0VjP8c6WXs69qeFkRezCHqUQgZ9tP2m/LokoZXY4vHfXxRvJG6i6m30hC+V7
	 d84mlhcWBnVy/IYIisNT1xsA/Sc7shn/OT59TxoVggTMt88lrxZbk6ULDUlUGF8S20vuE
	 Q7wICBfdoYwLl3IcN1p0+uWKzpqkNzpggvZxWLjB8szB61FiWFdhxrff0rze/zh6qta5+
	 79v8rX4loS95XvAhRO0ls5pJS91Hc6KIymU4ifXDv1nTK1DlU5vU1OzBBbzl92meDCp41
	 IsHmFuLQT4XlzkyEEOtcFZYU0vA+bu4vmji2c0lQpKaWkYpIVYdUpl/yugoOxDYjFVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c5vUsj4P/R+8nnpKMkG00pevqIufNswRFazQJTM8yQ8=;
	b=K3IP0tzNSuywvw+3x/3Xnoncgml7xSUYIcbC6l/TKx2fa7rkVrWpqQAumbjOnEtgobqe
	 G2a3Cf8OnOLatWDptLCd6CXzrudOxpFThrQMX2n7xTW4JqPKwTfMutHVuEcrRHwtdkzSc
	 QoDmkXKQ7qUCsOtlZYdNI3GNxY6S+FTof06HoIdc/gmZIBabr1srt/3ZSMq6tYS54lnm3
	 ArVbyKmAIEH6gJQJGNb4F6qSs2IAvMsaVdsIZ8WjtKIbdIPEeIN5m17OZbH5t/W5H9DIa
	 bZiXLz553Y1AJjt75caycHAVRLlS3kHpWx3gmSI/giGjoV3TDdB1+CCrVbM6Zy+TsJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5pQN22G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1CB606A31A
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 11:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5pQN22G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CCB31F000DA;
	Thu, 24 Dec 2026 11:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112692;
	bh=c5vUsj4P/R+8nnpKMkG00pevqIufNswRFazQJTM8yQ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l5pQN22GVZQp2++NottMJCCFuBL9jW1SygQ9Wmir/QeQPhE7RYssE1xo8pnOQz5Dv
	 7WXzZtES/UgFUMxhsC8hZyxkS/DfQ/iXCpJ8ZDklhpL6yn79eaHL3GxLG6J0qO/lVP
	 xQIQC/sUm4MYBC+I/bQD2M0qqSD4V+BWO0pAHlfLgDDrZbjl9uQtiUTqkw1XQvar0K
	 aZexLwUrnJkA4ccmQsUrTpGw8MofLMLoGK+JnqFDO8+/s6Jk+oOUT0Q2kV1zxCqiz+
	 6UILvpPR84J2ucX54jGnlIGQh/2mb0iAXgyE/bP5LUFl6ac2lWPl52sRrhwBMvHkyR
	 ffzYWrva6Yc3Q==
Message-ID: <sashiko-outbox-287254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] usb/phy: sunxi: Assert reset before deasserting
 on init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobek Brzeczyszczykiewicz" <admin@roadbobek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com>
References: <20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com>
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
Date: Thu, 24 Dec 2026 11:44:51 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("usb: musb: sunxi: Assert reset before deasserting on..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-usb-sunxi-=
reset-fix-v4-0-efb9ae349374@roadbobek.com
