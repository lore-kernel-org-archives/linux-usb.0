Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960906;
	b=qd8w57amq9lZi03SJRR7fYgjS5BgpLvzaN9henxIM66oEIJojg4grGekcqleTmOnEuOS
	 CwRafE+KvRiP9NT42syVxdcL/CvSII9N1FIzxzF+vf1yh4ueLj9jZhhUbsJabgTPVTdQw
	 wT3My8ABotUTjUWVXu1jZWlIq9YIxuB9emKy28utHY3lKprgNrGkiodG2SqLy1V2MCTFU
	 +KEg7aLb/kEL7aTWXunjUIU20+AfN2MgdqcreaXM6EjI+9WmjDg0tOAtV74eCmJsI5R+a
	 VFw2i7rmRO8jNWZ1y6ndWB8XKnoHbdVCcIgJS6G9nmdQ2KD7HKAvyJIZRWaWuNnw2WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=GeETAUGlHluydgiL9QVgHRwePVVVUSnBfrAKbQ9+Szo=;
	b=cGkIbqF5HhWuvE+4sweCnITC/5yB1010qjSVStFw0XWvphyo3PcngvWqc2e1nBkGGR5O
	 gP3slILmvSvc2jERSjXgu3gP6frpnxLxa/4wh6cprnYUETsVEjoLCzVaZi5dJxXMGKtTh
	 SMo6IElpozyu2KLxZ1nUo4fSPaqaiPyym6y4FQVSbPr+3iqrQVt9VkZhmLArtErrER4ML
	 2vpeDAXVK2TZdVr2SCO/++ZUiq4+4Ss1jUr2aaTTUAPq1XGerg30A6hjFQgb99vVsOYw5
	 eBA9dBk0edI+m1SHevfOvyiSEFeYRNdtrJuyrgm0FpH6iRF/8B8YEbcNiZwZ+VmIrsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="arl3i3/g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1ED606A31C
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 14:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arl3i3/g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EBB71F00896;
	Sun, 29 Nov 2026 14:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795960906;
	bh=GeETAUGlHluydgiL9QVgHRwePVVVUSnBfrAKbQ9+Szo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=arl3i3/gdA3fZB7yM3gaPkqYLXmlCAHO1VAIdbdmGBgoUikQALpfDSZkTG8Wukw0I
	 ZFkGmcqlwLkgZZYKHIspV7rpmLKuK3dIndNWWiwQwLfxj7++73jV8n3kUCWFv2M7+9
	 eGRH8yr+HBe9jbi8IrUgySeHrg+MVeMw7QpvyKW15ZrBFSRKsVHQwQJE+V+tZVwvuG
	 uAWjCiAkEOe0KkTKlAuv9L+nWYxSf2/sWhpOb4mJ1j0db092TVEuy3JGEZ3YFJ2Q6N
	 eNWaIOD4uZ+1XJlift1UwHtZfY9AW4p3SttUkKaL/D9V141j9UhxnpJiEbzeGubNUf
	 TNon1LKNBgybw==
Message-ID: <sashiko-outbox-239673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] soc: qcom: pmic_glink: Deliver notifications
 from a freezable workqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 14:01:44 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("usb: typec: ucsi: glink: Handle a restart of the rem..."): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 5 ("power: supply: qcom_battmgr: Allow charger changes t..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129134442.579-=
1-tvlad744@gmail.com
