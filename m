Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863161;
	b=2D/AUK03ICTmvBxU1QCx9VaekGCZS79A6xxs6W84HT55GuBAQtmDOIJUY/Ml/tf7xX9M
	 t6/qPs+BPEPe1PSFoZt6Btixp1TvF4fvrciFqo1lUfs4yWNYR2s254tRx3W2mKhuJPvsl
	 YqItrPZMvNjNNqreslUVynKN0zTA/ipQMNEDjsaqgPmQmKYcKF/pX/zjhC9lFLEu2nt5s
	 k0GOsvUnypbM5/JM2FthKtQOfsKBwbgiOn6iSJBSgNem5mBdcnDwxQMCLrOkTgvZuXBFu
	 Mr+RnQSyIrF6ujahHMpS9XagHEeJkEssrLCDSNs+9aIupSen8IxZWF17cbgJUvyY0jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=exVN+BH3Hd5A0GeYaT4rKzkt9upUUI3Sc49tX5DxFlc=;
	b=m6Z8bAC87vb9RGdZuo52GQAks43d/uJ6UGXcKzHeBasNzkPkGFRnp+9gHd7AJNbwdyVG
	 yNbbPxpumNu+bwJT5FdKliQKfDp/EQhH3CwKMcsSCq9vlxYh0cD1nwLlBK1elLkYKGVzp
	 lN2lJUDMS73RjxJQX2ID9fCdgXDMCbHM79Xn8DJ/ABi1v3McFnzNXMKE2nKCY7X/8pXVr
	 yr4KG16R6OdnYO5/EZd/MWEUUUpRrCFDaimM00Lbd0FaMwEU1LYQfWcxhvcd39AUmM8eD
	 Y6ujWCoYWVvNAEHvkOIlwIFk+bGd/1cniDQbDZ9eV+oKB4AoxB58WZcnbVR6vDiGqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfACdl12;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396AA606A32F
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 00:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfACdl12
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F19051F00936;
	Thu, 10 Dec 2026 00:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796863161;
	bh=exVN+BH3Hd5A0GeYaT4rKzkt9upUUI3Sc49tX5DxFlc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OfACdl12XlfpRro6kB3jMo+t/hf5RWiA0NQKq+FpBDGxXWXKTYgWlkdl5UeZ3srLD
	 aSc8eIiFs8ZJs5sT2mFP/JdG8sVQZrzFNe2Ym2oErn49CFptjnt50sWhb5vVZ9V1Rv
	 g5hXU0Y9PUdugM8P5BxNPxgBO4N+daCqSKfrgmkxjG48lTaFUbBCPTS+8e8CZA+NYo
	 DTOAE4wtRMzdE3kcflOLL/1fYBRZOkaSdB7S0gcrCF0KGDZv5J19tfhh6bczAusd38
	 AJsBkZb/oHeye8yKsAC5kdyXhiIfHgtJ7T3t2dnYPMUQhSUTXJHg4VfZwwTUK+xtyG
	 MZDoDFPkDv43A==
Message-ID: <sashiko-outbox-259934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] MSI Claw suspend, resume and ROM commit fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <cover.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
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
Date: Thu, 10 Dec 2026 00:39:20 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1, 3, and 8: no issues found.
- Patch 2 ("HID: hid-msi: Add a commit attribute for MCU settings"): 1
  potential issue (1 Low)
- Patch 4 ("HID: hid-msi: Keep RGB state in driver memory"): 4 potential
  issues (2 Medium, 2 Low)
- Patch 5 ("HID: hid-msi: Re-init on reset during resume"): 7 potential
  issues (4 Medium, 3 Low)
- Patch 6 ("HID: hid-msi: Drain in-flight MCU traffic before sus..."): 4
  potential issues (3 Medium, 1 Low)
- Patch 7 ("HID: hid-msi: Defer RGB updates while the MCU is sus..."): 7
  potential issues (6 Medium, 1 Low)
- Patch 9 ("Docs/ABI: Add ABI documentation for hid-msi"): 8 potential
  issues (8 Low)

Detailed reviews have been sent as separate replies to patches 2, 4-7,
and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796595081.gi=
t.derekjohn.clark@gmail.com
