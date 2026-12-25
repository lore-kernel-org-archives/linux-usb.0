Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242708;
	b=ip1MgzMsZu3FNctSR5/V6HdKnhSBKCCRJCREE+rMi1NdZQJ63uILyTyLTNJAZlgtcqtm
	 hEYWa/N5Aj88YXwXvAgELhnk4QsuwD7VEZiQ+wxVffNW2Kfn39U/LocPWcSNHcnz3U9WV
	 CYvEfjKYc0cz/uKLzg+EUxVj9DfkrHobhykrv89gXgTZ3Jr3o7sLjVypfIElsE+wN5o6t
	 q7KBxWXFUJbqJWnN/pMBCbuQF1x8ytSmH3XBPPxt40iLKAoqs3p3KdcZznx/+k8IuRUwE
	 kpolNcmfDkjOzRK7lxbO3lRgL50YPUlP+0YtaMgASy5ETlGmzx4uYwaos6Sezj5dreg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WQmZ0PW3nWfuGr4JKkNmzZqE/9QyPo1c9GGO0yRPLGk=;
	b=EQmVGqin7baBOtbNNxUd4u0igQSpXjps3/m0FIqTRsA3koSUPWWeONe+sM0ufk0K+CKP
	 8y1bb3KlkXz7Ty5QYt1KFwqU1h7Q6PLAlKxRPD63qhsJ8fx5p+GzaDrUPju7o6MEHLWAL
	 1ffl8Ruj/cx0syq+NEUG+q2J4PgjvfADG8313hsZluqobMQo+4Fc894OVPtPk4hmoC8G6
	 ba6VTMjj3r3I8hvNh/oh/98rRaZPTJLBPmsjxB2+4ZJ/ot4IHkLCH5iIOTcDNfus7Hw0D
	 5u6jq0+Ueng1BgMpAbtpZUCmQhlBJXLYFZ7btysCznIjkI2vSc053hOWTm7+xAsF4Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmYOBzIF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8E4606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 23:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmYOBzIF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7531D1F000D9;
	Fri, 25 Dec 2026 23:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798242707;
	bh=WQmZ0PW3nWfuGr4JKkNmzZqE/9QyPo1c9GGO0yRPLGk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BmYOBzIFWY9SLljlbzBWn0wWa9j53TxFFtj1A4hFWAqWOVMBBvegUJAegUf56q1vJ
	 pSERRSWCRF8HGb3rvb7gbPIyU7DVns+51EFdAPw2gTtFG+gDFyhyy0hLSDEtqifoTU
	 XXhHzUpK7VaQSkTUBPV2K74QlRgQZXqUV8CDI7csM6OSOLle96fCTJq5TCoFz+kaqz
	 n7zVRnjifyHBLriPab3wJTk3r/CPhIcNoRA+aEumNwuLww2fhpquipplpolauFb2lJ
	 WAgC1rKZSbTD6ROvqmxo0UtU87HE6jCYCaaoyjSIam8xRWjNcbNVmc3w+5+BRUbe3i
	 WJ1sd1jNH3F3w==
Message-ID: <sashiko-outbox-288539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: typec: ucsi: glink: support per-port
 vbus-supply control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
References: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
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
Date: Fri, 25 Dec 2026 23:51:47 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("usb: typec: ucsi: notify connector_status on polled..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225233603.2379=
5-1-gianfranco.mariotti94@gmail.com
