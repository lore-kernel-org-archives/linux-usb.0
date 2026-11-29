Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974613;
	b=u78TUkr55wV4xqBQdalY383HcU67bmDVWmsjfb5cLr+89e9ZcAqC4GSCDk9ejd4k71pS
	 J0h+7JXBuNfNCOd5mA2E9IFQ55eGKm4U7DExSdY0EaGj8KzZQhzyLtNIgzPKYWRjDzmHq
	 zYpslwNd9dZ3yisiy1qYGiz2IVPe+MWHqiA23yufm5hYaRCwsluGxOI6ks2hYOO6Hgsw8
	 brFh/5LR2Zv1kpAxgHhQwvHA7EMdsTdNG0XJriTWntmtWNiVF3YkjVzWREIxDLnGnn3q5
	 XQVTkNasdLh7nWkDciUV19zx35PvATropNTayK39HFbJx2QlkHyTQqBgvAd1YynGjqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VatB7uAYMxBkrg+JAP64m+49xXWXjIM4/aSjZCqd7F4=;
	b=kF5a4iXcoqR2BNDbthgZdHsE1NVkgR+/M6JII+BOSGc7XvWxKxSKKPOxjBuZKxgEVgGO
	 o0fo55EEYvnLpWvRwn0SWst9vWp7CoeqKLgL8ZH/NQdzzVG8c7ECrnAlJKYxE1kPl3x89
	 QuTDKd+Sea2Pif/WNfw931V/2YPUWMsOLBUyz2/yB43n+bd9PENMCBDgUVoifnPEZE0BO
	 4UIcTok1d2ZwUSvAw2TeoBnY9lz45qIY0QSqSKbCEz1ea68rMFeMzgVPL9yVHb3uZ5b0v
	 e2ap/V5GEUaUdroP5i6nASYFkuVGBW07i32DmCFgiHvmcq1dO+yeqcCgLczWEgMSZAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwtZqHPT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFFD606A31C
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 17:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwtZqHPT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96FD61F00897;
	Sun, 29 Nov 2026 17:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795974613;
	bh=VatB7uAYMxBkrg+JAP64m+49xXWXjIM4/aSjZCqd7F4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XwtZqHPTYy+XUO35lTYc5lFidXyTaD0ryWIALWJ41gm4OYZncSre72GKHvnk7KnOY
	 HV4oFsQIofQ/Hz2sOxR8jJWAQhbC9StawYHO8S0dI7VmrQZiCbrrAWHIkGTmlVF3vs
	 37JPq0qjRlP1xqZDg30Vzf5s/hDxfZwkOYBakTbXonkGFYBaC3mkY15eBhjZoTBtDz
	 6TBnEQH1dnsu9uKCUKj5WnMSTjLQLu1+17XU0dAJ5Iihby1YSCDWrpvZ+CJfXMf3bF
	 crLDMfNC5oDYGBC+Dh7Vjn7Q3HutfcwOrzJFyJ5KzKEG/1EdA6xp73DGRNW5dZir1A
	 SPRp3DmqrOyvQ==
Message-ID: <sashiko-outbox-239852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: extcon: ptn5150: Document CON_DET
 enable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marek.vasut+renesas@mailbox.org>, linux-usb@vger.kernel.org
In-Reply-To: <20261129174205.292359-1-marek.vasut+renesas@mailbox.org>
References: <20261129174205.292359-1-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 17:50:13 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129174205.2923=
59-1-marek.vasut+renesas@mailbox.org
