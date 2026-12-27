Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337674;
	b=cTwxrb3M9S06TysHLmcXizylTT4o1MGVkri/3FF5FdYxnEoWGcTEhbxHtf7YqVkTsCys
	 sVGhRrRAj3fWX4tM7aivnLkvJYdKkYxi4ER+DN9wqCZ4uBSMSzWaY/iVkAafObgo2Fowi
	 4gML/KTWuTCJDtVMFdrnl2FCynDasaMvpj1nBcSzdi6AbpF5yfMazA12WZ/MTsqNXbhph
	 87FQS1jny4++Cn6eVkIcd43xobCNo4PgqxZzmG67nBfy11wyEktFFVV3B4hf1rwtyMzIX
	 vOBYVMaisqqJfv/Q+Hu6zd0+8XYsc4bZw6nn8sTubmCEl8V+tQulD3SlANGPmoUtxIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SvfjAGG4e2MmiHE9Itidq1gKS5B/JS1vuLT4X2UAkQ0=;
	b=OfVLje7PQaVzoZ9f6v9Wj1Kkt0m36nIhBQUp8vkq09izKf5Gzp/15FW9hhvM88cxaD1+
	 dxq8GJbK2ebntLjA1S3CoMzV8/ww7s8v5gu2ZewYHwq0y/G771qdK5wIeRKJCIgJtJpvi
	 OHMbBARHvnzSUEh8qqtKCUYJawxYgZFr+BbzcsRpKkPWU8scWBM7g089bFLdFDbCTCEZ8
	 ETzhcpJZEXPjrhOddD+IYbGQTmaYo67VyPtuPBMfw7ritGUUsdb4Yq6W24BSByrGFNUxw
	 fxLFY7UcEUi3G2QNBFEyAwCn6Xtg9E3KD4OhE2Nye8V6pPZPD7ibTAX7/0pLOVNqm2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDifkaDo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326D3606A33B
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 02:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDifkaDo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5EBF1F000D9;
	Sun, 27 Dec 2026 02:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798337674;
	bh=SvfjAGG4e2MmiHE9Itidq1gKS5B/JS1vuLT4X2UAkQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FDifkaDo8qNfWbyL9yLRdTYPqgzAC/J/lYlYQBmAPRTQhg9mdhCRKOJzOUzUgZylc
	 JadDeqwWNO5is4PM6gu3KuO/nRQ/NlMU66YTKlZvyzH0ma15rIE4uh6l2mrEPwieW5
	 E+HwBIjg3FQcyjt51Ssgo3yxU/v2qxJ5CIiVMU28wz7lG4tdnezRVc7k649iI2ELa9
	 5pDcof2M+0Rw/9v93XoI3nUDN7o1RBCojDuje6JgtIkKPEQoktjLiCFYdmXA++vt/w
	 Ss0YWZKyU+WmnTHQtiH3sL6Kue1NjffhS5p3vgtsO5FjlLCWRiiDqDGAUOGOEMt26X
	 cLBlB5GxI6oqA==
Message-ID: <sashiko-outbox-289326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 0/3] usb: roles: support two connectors sharing one
 HS data bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261227020050.679134-1-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Sun, 27 Dec 2026 02:14:33 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("dt-bindings: usb: add USB HS connector mux binding"): 5
  potential issues (1 Medium, 4 Low)
- Patch 3 ("usb: roles: add USB High Speed connector multiplexer..."): 8
  potential issues (4 Medium, 4 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227020050.6791=
34-1-xiaqinghuan@mail.ustc.edu.cn
