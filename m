Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680222;
	b=DhQK5/13rPq5hAFDfDQmDTTHb117I0fs+tHnUOJ8rQZbPxUeZdAueDY4M2Bh572V7laL
	 C5qOyJ71dV38lKTBjC28Evf5SDbIWu82pNUdMY0maerjRJrSqg5cvopVmk95wCpRdpusv
	 H/QgvDYrnXmpbqlFrLe5H8JiSGV2XNmrCzj90+374APibhips6Rkw0ghRY8LVl25aNGcs
	 XU7JA5cdhzSY4l8XDXQDYUS0cdDNZb7YKnpc+xL85dCwnjGpYT/W6rqzDxOQXF+hj7H/O
	 Ib0IAeH/gfHBhcOzPLQ/kCIKWWfxXGsUI7bxznfgzlFcYLPTq0Rs+9nh1V8YR+X9E1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EAMTgXPZ66JU5FWcp0PpoOE5DSERRybfvYxo2Olnvkk=;
	b=3U5j+GkMiZndJ10nKG49+V3Q6fv7GMRfnxmNt8xN7IfVAq2BdtA5zK457dsiPMOtYAsm
	 1iX12MNCuDgsvcD99uwKLUG9LshOMVzd6OeTKC1lPazQwWVeJnu8oUc9HpE5x2xHLJJyk
	 airDzODDt1aL8qRShqSTZodrPCrG3UNLY5liryV8O4L5X1L7OJdbweb21Da+IAkuEeoJw
	 RlhkfmMom156tRsehyFITShhkGRxltf++1FbQCFCmmjilEG6K258sF6JFTJbIt02R9K6u
	 Wleg2dEpLf6vdtx1NO9IrohyZsTcxqs3+Y+Ij+9K2dmKwImB0qwgDPSeRT6E+/g8D2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emeAGt87;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A48606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emeAGt87
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2C31F00936;
	Mon,  7 Dec 2026 21:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680222;
	bh=EAMTgXPZ66JU5FWcp0PpoOE5DSERRybfvYxo2Olnvkk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=emeAGt87w6PgJqJ+Q3ICD1LHJuH4WmA78AwMaENNLW45Cy4cEMo3XQdKW6q1KFPjk
	 YFrwDruhQcr3MKgd3+hpRC20LLkBAwh8i188zrBC4CMeHd2SmlPCvxaYv/An52u2Vf
	 +lX3n0mQzazTepnI9e7Acg2zsf3/GKl0LH9dSLLXsOZZIA73X3pfhRzaJ/BXP89hrM
	 Xk8uyFv0l9GZxg7Hp7tfikEvWQBeB0E0QM8YZwzYTcprf86kFbpjmNXgJbey83Jz2u
	 +1NM4ar5XFPC2yswsz1eysShNm4XSsBjePQpGuSWh++aBdkc5AMsRMKIQEtWlNDUPG
	 J9H9j4xxD358g==
Message-ID: <sashiko-outbox-255209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: dwc2: gadget: two fixes for stuck OUT traffic
 and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Malcolm Macdonald" <malcmacd@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208-dwc2-gadget-fixes-v1-0-1568b806b095@gmail.com>
References: <20261208-dwc2-gadget-fixes-v1-0-1568b806b095@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:50:21 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("usb: dwc2: gadget: NAK OUT endpoints that have no re..."): 3
  potential issues (1 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dwc2-gadge=
t-fixes-v1-0-1568b806b095@gmail.com
