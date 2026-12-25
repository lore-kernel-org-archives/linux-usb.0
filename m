Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208508;
	b=qnJuO+L5UuDee3fp1ArIM79FcJsAJsrbJxTUw++2FRC7ck5lByK8eB+BZIIlxrmNjtsM
	 i/wXPfJUbNt1hlShyxzlwX2u8ws1+JV6S+xDtL0XhEIJuicLE18cHK02Fqmznt4BrdwnE
	 e7Ks6jwCjBHPwcK+feWKJhxK5RgehJfnTkVzGjdXL6Z6VGMP5ARCOr+JSVUR4VER9HSLQ
	 /7QlCb24XjRg4zlS+mM+qDEUu6HVsGxirru0/ff0vx/YsOPtZ6k2yGWlJ9Fv/00jApW++
	 oHYLwSnhljeNt/D9vSenbs9VBVmoulQRpITmt5aY7oMbgDykxjAeONSdaIkbYzqqGQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YVHShW5iqcA8KDCJqaMYMcdXOWw609m67OHDFjZcnPY=;
	b=PPdgeEOfw8EHFC+iA/KdjRxINiMF7WZ6rCjA4bNcYLhxzAkoPsNyZfITQt1aG15jUnl6
	 CKV2M3QxhJm5EWiYp9RpWOIqhZvCWtDt7thS3DlKTmTIlfMIeLQ3Kg/pSDlclO0P1De3P
	 HfEQebnJRA+U3D2WG2syGwm6QczzcTh613+P5XkEmcksh9f5MEU9FFZLGsBK+aU6uiXFD
	 4KLsICC+N9JqIayRknqclmi7UZduhojQTDrwwKUZxA1tGeOFWXcZFmG+6910ZZmSF2tLV
	 YqXK3+B/dGfx9MvK+3MWSdFvJYLnhnUEj7xoidJ/ar/AXpDDyHtVdDjEy/u05FBv91A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+3MwgD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBE4606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 14:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+3MwgD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6601D1F000D9;
	Fri, 25 Dec 2026 14:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798208508;
	bh=YVHShW5iqcA8KDCJqaMYMcdXOWw609m67OHDFjZcnPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G+3MwgD3ez1V0yOcl7qvSZHjNgdE2q3VGLY6hzPDR/efdo0fnnkVBc+NTgB2JOdgV
	 I+7yqXwHyBEl5zG50XKCeXDu1ainBlwu6x1x6KKvyrdG8vgDZHC6hwZ610tx7SQXfX
	 dxqe4Jaz+8yg29EOacmeIh+GmHXfAy87PbwM/xCG2KrL+L2hP6pmrhbQFthnRGtR+f
	 0f/Q7kgnw/C+Cn367vdnPZwDrief68De6RhOeC9xhUzqmhrIvM9R8dHH072Fi8bBHX
	 kCtbjZvPvAGRI/nlZVM0GAkmUBu0yWfAjBfGhRV9QuGa5yj4cfgvmdEC0ZSpwQeOT0
	 mp6bqQD/G8J2w==
Message-ID: <sashiko-outbox-288306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] usb/phy: sunxi: Assert reset before deasserting
 on init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bobek Brzeczyszczykiewicz" <admin@roadbobek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261226-usb-sunxi-reset-fix-v5-0-e1f66b70555d@roadbobek.com>
References: <20261226-usb-sunxi-reset-fix-v5-0-e1f66b70555d@roadbobek.com>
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
Date: Fri, 25 Dec 2026 14:21:47 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-usb-sunxi-=
reset-fix-v5-0-e1f66b70555d@roadbobek.com
