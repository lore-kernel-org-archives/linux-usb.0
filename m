Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054191;
	b=VnKKAP5wjKnZiLs4VzupHClfJP9qFMKdPfMH79LtoGU56voWJySO5++HZZoI/2KQFqvd
	 X5HZRZODr5zgaPH1nwdgn3Rcg5l7FpHgCbpMfG1ga9e2ecb1EYWF7gFPaxR0B3gyLaybB
	 6xK5HBGCVz0RFKsAxLejHLy1R98hx7nN/9nPTl9BIWSToCfbS1f0jw4tJl9cFU3+1V7kD
	 VMgSkOdwefXTL9Fzaf5wavghyP23aCeJs0C02kmE7PgviZ0D3RZPJrUPhie1BtrkIGNPK
	 mncOAW3xmVrglzSew4fvcEuTamarJvsxu5yPH9FXmmaZQZ2jsPGL/W7QZu3PaqlWcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wj3IMyu6YzIBJlpvjoUKUjKTTGY/ms80JMpLTwYQZFc=;
	b=Tmw/kMGtU35SaX6gj7t/uLhr6H/LFDLcwKnXAKHayUTABkvmpwrqUxnsws0/qnChBCTS
	 lMpTDOKXRfTCjIXWNpqMuQ92BMk7jpWaSqN1tDMbZAngIsCg3mzdJFFEFQ0s4FPv70Bah
	 duICDHLtDq4sQvhIRE1m329OjFAw9InUkaekSl/aCNkuTP02Nhi/d4SeKrZD1O3hhGyuS
	 cULUBa1OmMpuxjGynVoJVAcEXgJ+6tOUSGXjt06QNByOunJ5sh2cobKsv2gwhXF0gYrIz
	 jlq90HnbJ/seW/aKziPS6yWbXYph04s3qtutrOJInD0tdGLnR1Zw/Vc39PI72n9OopQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohWcldc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A034D606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 15:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohWcldc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14B831F00919;
	Mon, 30 Nov 2026 15:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054191;
	bh=wj3IMyu6YzIBJlpvjoUKUjKTTGY/ms80JMpLTwYQZFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ohWcldc6d9SjT69BQmxU7js23gz9RJqd+tJopJ1TLuQd5Il9DAbIUUqq8uxfgtC+M
	 vKTd9uBTJXZfsKBl+1BCCFf527fULNh2bvpKnptV66pYqg5RH1bvaBMG0ZLQ0/OlLt
	 BF6+0FourAaDj+wcV2JX7tq5Ywve8easeIiOUW2pT+cZkaz9h35WdXHcnQS30gdir7
	 W6tsmYoNuiey1IBy3gO2sAQZfdMwPLt90dNuOGEcwbHk842dfIN2zLGnGTZfQAKC4i
	 /kTxxG5dVnpNXkZCaqQYpNcRudnLvoojSkFhKF93kZaVqH+iwiPCK6aeGDgDSrUFHL
	 06N4VEhrzzo9g==
Message-ID: <sashiko-outbox-241524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] usb: roles: serialize unregister against
 callbacks and fix dwc3-apple lock order
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ilia Snezhkov" <iasnezhkov@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130154304.90482-1-iasnezhkov@gmail.com>
References: <20261130154304.90482-1-iasnezhkov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 15:56:30 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130154304.9048=
2-1-iasnezhkov@gmail.com
