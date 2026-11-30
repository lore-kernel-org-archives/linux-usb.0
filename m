Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041626;
	b=pVRrlyY9Vf19uzgejFNAc3tr1wj+aYAYVREbB3lyIPWzUrIyn2BQjx4PyGPdHWjOuhxt
	 t3Nb2T6JSYSd6nUNTT+AmshdPZoLoMwNKS9bQTeepUmgHZS1WQlQ7cV6jN2CZ/63wIUVP
	 fdDyelUbqkcY9iIluCeArAHAXnFeQ5WRdyF/fUHqquekgXxAXm3RKDS6uaRwStsURVCh3
	 GzdC3w6z1aV9z9ohIolTc0zn50638CqZtghsFbiYc3UBiPfvzdh4VloRRim3VeBBHhLJd
	 CldUTwnD3iGuabGGtCs0k8fysdQ8Tln/Pf1uafvav8a3muV6XtY0jY3kVViPy9ARjjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Jx5GTnZ5zCf8Jta/FMCj3J/CzKjeArIm4FkrhcuebrI=;
	b=RWXW2jQzRL5m7xMMwU0ZTD0udUd2IpiD6pBHZHKTDFpkir0/sd/1dVoOuMMokX2hoODM
	 aieyzWGv9w+Teph6MPYRjDoQVHSDhh3Pig5yaXQcFoae1K7g5awcKQAoOTbJl+rie1wgC
	 VpA4hyDwWVR5hOIcytQt9E/0exH6DL6b/SMSGkDNHqS6dGNqov1TVq+Thd5rlQ2uBe/3M
	 lR7OYurbuFBN4R0O9Vl4KN7ILpgTWNNGlQ3e0KHhfNuFhZhvy9LSQK1PY6wDjFQYACucc
	 YmmC+PHDIzrx0NGJwnhWhEC6xKIltt5oXTIQAMgVHHA6A+IYtg3RsTPjAAql0hu7xmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpe5ygqO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56980606A33D
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 12:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpe5ygqO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C331D1F00925;
	Mon, 30 Nov 2026 12:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041625;
	bh=Jx5GTnZ5zCf8Jta/FMCj3J/CzKjeArIm4FkrhcuebrI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jpe5ygqOI+/88PH75K8WkC250kL54WSqeyUlg32SJHdJYHRS5Ia1uT46AzLSH9ko8
	 qD3gkstI33WFT3tqF99q6WEhlIIzRIZDKw9s+7NGXD9lPorIerfUmIjZgXoxaTVVZi
	 3Nwrk8VtlyKNXePLpgpfXRvslvdz5lIUhSkLsNjt+35fwtpr8+GokP3cfs7JFkjMUw
	 iLfDQwld1W/X7dq3GT05gp/6B3V+kpWimqk/WfP26UTJbOP4NuVSAOFpnc6wskAPGC
	 ctU/JBmJdnO7YWsOj81dLbEYsntpaId/TL3Yysxr+F92377yS0S9zX1o8DVeyG8kmj
	 4zgjJB7OAVZhQ==
Message-ID: <sashiko-outbox-241051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] USB: serial: kobil_sct: fix write path races
Reply-To: sashiko-reviews@lists.linux.dev
To: "YuanZhe Liu" <25031212351@stu.xidian.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130120548.8509-1-25031212351@stu.xidian.edu.cn>
References: <20261130120548.8509-1-25031212351@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:27:05 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("USB: serial: kobil_sct: serialize concurrent writes"): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130120548.8509=
-1-25031212351@stu.xidian.edu.cn
