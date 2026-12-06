Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526442;
	b=uyYOo1T2Kh+KuEbKOZ8Z6Y4qTsH5AspftaTcF0BUK+fLWpuuSzOHfY+M5W82C95qqWJ7
	 R+Av4pYZfuNlClhEoo7BIFlGk1hGaWc7bz+zDFKPrKDLehGYdOdyIGf1ZZMNhRu+AQu7G
	 KEnzHbfdRrisLIObriWf8kbYjSl8loambAp4alFWtegVThynm5OILiqAf4SCPNHFYXKpt
	 Et1smpaQQHJ8WQxd/G+SOPtgK4GfEMiUnZBgwUiY97NUyPKF/34wh9aofgW3F7ehSAN8v
	 j5dhhGYH5ap5sMmsrrgY6eKFwoU5qe0mnpAier6IPqZw8ZFh2eP5BczgiHCe4IgzR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fSLEBrGCJT5h28/Tdwt76P2QjXiSiTE94R3yf7/Jngo=;
	b=IA+D8CvcEcnpdDop71/DnCDsGxa74b6GuBPbJLIvaxjpVy7Pvi1q9zbHfGTVkBnmgMsz
	 IwJH7wVEGqzB45MzyGc8VCYqEc09WT+bIgm4VrCSV92/i3SDKz3jGy+q9TAP3QT6Z392f
	 Px1oo32crbcjhV/cREQmCRFOfmuvgbIiXlbPvQxpJpNOEYiwpx4+lRURELHfos6wLrUdU
	 NsVTKE5bwrdlEGoytBCDOTV0tF67Ben+QLTpSoeEw6G6KMqpPVTTlZZchI9cqjL4Q4968
	 FXHBnMiET0vMSAeUSvyfpGUJgS5K+zmGB/iKsv3UUh0sf4zwcfXbOhgmKcFsLWxJavQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/k/R3p1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F771606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 03:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/k/R3p1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0805B1F0092B;
	Sun,  6 Dec 2026 03:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526442;
	bh=fSLEBrGCJT5h28/Tdwt76P2QjXiSiTE94R3yf7/Jngo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b/k/R3p1931lBKwlMQj8tKn7380/JxqWrAQaWg4uDpg7ZdreVJPqRcUbZNuUwIvwp
	 FDBAxt55qfcRNEs/bgM/snIEEU6dnOJ6KvbzyFzw7x0DekbZct335NHhLlBzciebMs
	 jAL6UQ4mUcJTEHTWBUs/o3kOBSgZoVDBPafHUrq11cnA4pGMuiU0rEi815IVQch0/a
	 VeZBl9C4z9DYSjZ2bRcThO+mL+ntspQ8JJcTnvPz/WCIiPfsIsIYguR0cJviz6SJsJ
	 Q6t+EeU3SpRyoDrUmSRLXT3gq2duK4IvVt68we5m3c/wN4x0Bb2yvkgJZjx3zbJAIG
	 krh/5+FO1KPfA==
Message-ID: <sashiko-outbox-252107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/12] usb: apple-mfi-fastcharge: Fixes and cleanups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 03:07:21 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 12-patch series:

- Patches 2, 3, 5, 6, and 10: no issues found.
- Patch 1 ("usb: apple-mfi-fastcharge: Convert to devm resources"): 3
  potential issues (2 Medium, 1 Low)
- Patch 4 ("usb: apple-mfi-fastcharge: Use POWER_SUPPLY_TYPE_USB..."): 1
  potential issue (1 High)
- Patch 7 ("usb: apple-mfi-fastcharge: Restore charge current on..."): 2
  potential issues (1 High, 1 Medium)
- Patch 8 ("usb: apple-mfi-fastcharge: Serialize charge_type acc..."): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 9 ("usb: apple-mfi-fastcharge: Configure runtime PM auto..."): 4
  potential issues (2 High, 2 Medium)
- Patch 11 ("usb: apple-mfi-fastcharge: Rename battery variables..."): 1
  potential issue (1 High)
- Patch 12 ("usb: apple-mfi-fastcharge: Simplify match and proper..."):
  2 potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 4,
7-9, 11, and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796524906.gi=
t.rosenp@gmail.com
