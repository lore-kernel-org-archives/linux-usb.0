Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000501;
	b=AehFzN9vGiuPVX+FYSQLZvNmCWou7UzemHF939a+mRjrAhzncgdbuwJ/aNo6EYruL+1p
	 n63PPc2uR7SuSssKsQNnUVrqHoVn6MIW5W/m5R9ANsJY/2fK4UHzeaXDyaC5KcED+49Xm
	 +8n0RbtYkg3O0JuJB5KAh66ypGSNLy9RRUQ2gGqYGo4/QJ8Z9QEinMT5WentJJB3k7FWS
	 f2YvMrZbRVe/0C6fa1LLLAwKePm4isQLzDIqqq+pokf3y56yuZ2S9KQuJhC+Y70+RRafJ
	 EDccD8Cpf3LaztRVnNhWEjjEvfyWPMVJe4PVWYS8AqFcsukXEV0QI3QIUru8mzsN80Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ko1E/DbD/sU9bcshk4Ka1dsGNa9EYtaa6Pp3+yZRIW8=;
	b=Vm7ZqUhhzR6hHK7DG6fLm8cJDQott0wDd1SGRFTROqS1wtmcQ90Tt4j3Yq42bdzOZovn
	 /6ygBo4iwWoi3TG5H2XpHgp8UgA6BaJrA7QGwxSfts5LM+/EX6kB/I2M4qLFz2i9oUN5H
	 3ecCVu4m7NsKuY/Ix1M91swqC1OpIv23qWJjGNi/sXSh3gaiHK4qpqhWTjoLGZp16sJwQ
	 6dI6q2QTlRGBHXl7KZWDa4L9kSdHFAmXlc1DGaYs9mSwHDcDgHNm+d5PTDmSUGyy4aCTS
	 VvIQFM4LkfQhMHXFzPQljG9jNlvBLzyzdn0uhN4s8vp9pv0xTvdaC39TU0Y6TMNNFwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hfgh0zr9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79ED606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 04:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hfgh0zr9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AF231F000D9;
	Wed, 23 Dec 2026 04:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000501;
	bh=ko1E/DbD/sU9bcshk4Ka1dsGNa9EYtaa6Pp3+yZRIW8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Hfgh0zr9/dQYrAAcLMQTUaO31D1yzW9mVGJHFpXhMVTkUqpJoNLDxhlGl43m49KTW
	 LOl8cZXMqP1dzTr11+YRcnZJXi/hQGJjUUqzcXKCD7+tkKC1D3UUnNvcU6g+t01MLC
	 E3eY3O/IVtdqzgeYIxRdW8XfN7nntzDo6G0ulX2hPipG95fNXK00gnnBNfqyLyS5a5
	 UGP2tTqQzf+gIvAqH9N++6WSMOJ6m6oxcnA74WUHqrKrYxq6l/C8fSdlA0odc8MeV6
	 T+qfxhxrfCZ5hFnMrAWAbhL474gIc20HND6GPiGxtyPpG1XE0IpLuvcgYsnNF/vyig
	 AJK7jsMDjURZA==
Message-ID: <sashiko-outbox-285501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_ncm: free the pending NTB on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261223042302.4184323-1-zhenwenliang@google.com>
References: <20261223042302.4184323-1-zhenwenliang@google.com>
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
Date: Wed, 23 Dec 2026 04:35:00 +0000

> ncm_wrap_ntb() collects outgoing datagrams in ncm->skb_tx_data and
> ncm->skb_tx_ndp until the NTB is full or task_timer fires. If the
> function is unbound while an NTB is pending, ncm_disable() has already
> cleared ncm->netdev, so the timer no longer sends it, and ncm_unbind()
> does not free the two skbs. They leak when the function is freed.
>=20
> Free them in ncm_unbind(), after the timer has been cancelled.
>=20
> Reproduced on next-20261210 with dummy_hcd and the host cdc_ncm
> driver: unbinding the gadget while it transmits and then removing the
> function gave 60 kmemleak reports from ncm_wrap_ntb() in 20 cycles;
> with this patch, none in 20 cycles.
>=20
> This problem was found with AI-assisted search for siblings of recent fix=
es; I have reviewed the analysis and the patch.
>=20
> Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223042302.4184=
323-1-zhenwenliang@google.com?part=3D1
