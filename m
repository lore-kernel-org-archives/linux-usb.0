Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638818;
	b=S0yd7ban9y/m/zRQhPypNRW7qs+cOInDe9n8iwgTgs8k5vDnMy3bgUxzYvpQBkmnwk1H
	 qS0l98VPNfqB5m3ZbLGTlf/7+5sKSvlG7BIAJlsZT+iAganFwGZucSAlYzZIz2juITHG6
	 czhLg8GKN12ciQZLzcTIuoXQQGVVyFKpjFwQtW5ad4gU2SRjmn4QhoPESxmTNjobhkDJY
	 w2Fzpwatczp7QgoEIXaKMwuSOntzwXh+LUtmnXKBGwsfJJv6gLJtM3OHjfNokeGpvqKkL
	 KXcbxbSNAsbVXKDPDDIFiayv3BGGRJSDuXKcct7p+2zqaZDuxO3qYUYaRuH2iuipXzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638818;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i+FHg+Lc5Elv4cFNCgZ8IUTcpyEnk97yUGTNdjnjEz0=;
	b=5HZmjBsHUYvIeTxaaVlYAS1a29Vv/liKURkzzDgh3mkLmFLaKYucoCeMbOgNbHqMrp2v
	 khM7x+wIjKBDYsoNBxJMMfOlivplGm2naZwJSg/e747TvFJCdvuYiTR+CkkjmBssWKgCQ
	 t76fBU8rfGNmiW+Mcn5PTab5dcalDEItNE4z7/sTo0+a4L69Z5M6+zCQlCN3Rgvoq4S6n
	 LhSxf8tWmET0KsZCulCTnlnq753ROMP9xx74qd4bE2blDmTcdvafCoXMhKkYPKwme95UG
	 3KFvTNV1Kv6vqEJKDJgBoNrQEu/L6ChQqx9b0mbywYVfCQMC9GbgUyfTRD02RVlqNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISgWwFIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85EF606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 13:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISgWwFIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316351F000DB;
	Wed, 30 Dec 2026 13:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638818;
	bh=i+FHg+Lc5Elv4cFNCgZ8IUTcpyEnk97yUGTNdjnjEz0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ISgWwFIRlfmcfRvnjd21nwMhhjtYhUID08EUDwDIcLOCUzRRCAFSB5HGFhs7eAak6
	 VMUhWw5zvgGSNJqqhHkNhtyVtYDxuT1EX4P3NPKp4a6vdTuAwcnjXpIGW+EnY8/Gvm
	 l58W31cieLEJKqeezTjnaynWwIzVsC9IJmmeCI330WObGH84lw0QSMlscOs53K2yO4
	 MMO5v501/h0a4BFj5NnP3szUMCC1NErUEPyynM1Yh06VdIZ6AII7inO4gcCSYqZ/L+
	 e8xBe/evHSUdGZ4wTlDG5GzenCjee6CoRS++SRSBa/Yt57VCXHrwd7qfg48hq1yTP2
	 qhf7SQBgcexLg==
Message-ID: <sashiko-outbox-292894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] usb: gadget: udc: add a values argument to the
 request trace events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230134425.2400344-1-sashal@kernel.org>
References: <20261230134425.2400344-1-sashal@kernel.org>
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
Date: Wed, 30 Dec 2026 13:53:36 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230134425.2400=
344-1-sashal@kernel.org
