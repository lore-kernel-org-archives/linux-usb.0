Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061679;
	b=SXjWBotxtKvS0OPYbY8cVzSGjIkZGCj8q7zd0qw7hzVkHsa99G5zzFfBAvBL9GBnKsXE
	 UVGpl6f0C4NOoLJX8KkC+Pe+QsuvgqZ0pAgE1JuprQB1WQ8vgjVxb/p09n/Neabjc+iyP
	 Cu2WKoht9a6GSuURxNmxOERL1BqhAxEqAIL4cy9WTBJfQWUZ009JJeZlrNg1k7Hzy0IPZ
	 XQDP63NDz0Y9corfsWDeAPKILAi4eQcvnOBTdT592tpHYRGvSOObhfxYjz4gQFn7hooy2
	 vcIqAoebbY1nmn40fBNwgWByCv+k/7dNSXUMVfBcROBfkQ+zNqFor2oTF58QaFrnX6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=N7dlxp51N7HgoTm8EuANARfMnUitbtSFYN+p3KWTr3E=;
	b=NZqFpdob11vrNsHa08FZZZZngA++jqMFqH84KqmnrsaLwrdDwdI+DGD/bYI6ryEXeb0S
	 /cC9Wj1pOoAMAveWO78vAIq7st6eyFREZEzdDtu3jqj/X838F32jZwwhlAUk4V8q9fpGI
	 izy8DRnxMQ5AB9ZHXyLGnx3dS0yh2fb+PjvpFDdb74sOl8J0/TasvDSFzV9vgSwNFH+rU
	 Jo/NDePy/f13i1dE+GdAHqrMZq40TtK0a9OTctV2G3OwgHet82pJLNlEKXkGR/AmLhe2T
	 F8Fr8CLPb7rummTaSUf7y/RGhNErin1DVwA88r/JxPBr1XJAwfsKGennxAxVlyjm3hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfxsmCCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D44A606A327
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 18:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfxsmCCU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F69A1F00899;
	Mon, 30 Nov 2026 18:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061679;
	bh=N7dlxp51N7HgoTm8EuANARfMnUitbtSFYN+p3KWTr3E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TfxsmCCUoyWtECojivO+pEr/3CvIcqsJqu5JiuLVMwGcggXbyRYUlxseye2qGaiwI
	 JOlv+vrveBJjdXOzqwT5H0dJt3p45VaRJjrfKDz1Kn8ZOhnwduMIDFVTSMOkb1FzwR
	 YPUsm+0fiPF4BJQ0qvIcgAxU13ZGviKl7uO8rfjn/XDus3b3ZnoqRc4vYjLrk66Wcz
	 KNfM+qzhVZZUS3qQ8pmIb/0zowhRzjc7gPskLNp+9npWS7qw2duBHwpPvKK1/8sbtO
	 8dryWkX6GrNk6W/9H8NJ+3v18fY+W7IQP9IjQ+JVz4gUlV5T2TF/3nxTqsRxQ0lym8
	 HjMvCZDWE/X1g==
Message-ID: <sashiko-outbox-241766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 0/2] Support dynamic icc voting based on negotiated
 usb speed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Kurapati" <krishna.kurapati@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 18:01:19 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: dwc3: qcom: Vote ICC DDR bandwidth based on con..."): 5
  potential issues (2 High, 3 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-dynamic-ic=
c-voting-v1-0-1a05a5320adc@oss.qualcomm.com
