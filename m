Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506041;
	b=Aj60VRLccu8UxqIDh/P+jGbja6pUevCJiuL3osbM3nH8NC+VAcmKPDieVtoabjus8aVB
	 qyka7uvVBmtv3Eb6b5BZQ9GVfTfphKzaOXbwq8RcMdhK7xPCU4vxQNi2Fcn1EJEf0rkSB
	 1I0aDGA2y/C21GckbKrhQZnufcu6LT6WyFpMRa/YR+Es2osZnf8YWDnqxN1hbLZ4XzfLx
	 0HV4vDT5cNLVWdvDfiFf5ZRxQc+2zo7z0P6L2SQN6+C6AzNGksQVqNklX0AbVJSRtEn2H
	 nzcZt9ZzzXivAv/nYOKQ1mvcU7fQU6WTN+76AkKH7TZUUsXe3BFontQJNgoVLdA9HPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506041;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=AOR7JDrbrLKdmdcz71le/Ib/AwaQQZSfqJ+Bg5b7ufE=;
	b=aKMIzR5DmSILY5fTUI1M94AxVVih4VLWwgImZ+kNMmetkBx/oEcdpyDSszRRk6YkQR1l
	 XVtRJTPdQqwTkcZF9E8LFzJgs56PPg/A6il34UfTEeFwAnyQ6cO8XI0ffkanP5MufKx2l
	 BDT2a7lcKZQDPv6Zw8lczDTzkcbZOAAuD+Irpx5NZ689tWO0RTDuXP+5N7uW++tVjbyK5
	 StocJ0VQS8M8280MTjGafWX7LLsBfSJy+3ZRvzeyNKir0fYrZmvCtWF1v5bR/j7YwZ6JF
	 6pEKuumUq6hjcmjc3WJWmnpHDTd87o+h2vsbt6kGsonwm/vXswWa9C8TQB+Zi16+tdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg3nufHf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316BD606A68D;
	Thu, 17 Dec 2026 11:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg3nufHf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6891F01565;
	Thu, 17 Dec 2026 11:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506040;
	bh=AOR7JDrbrLKdmdcz71le/Ib/AwaQQZSfqJ+Bg5b7ufE=;
	h=Date:From:To:Cc:Subject;
	b=Eg3nufHfiGf4J0YWBHrppLOcq59WmcKSFXT6k0wUGsBzWx3BZ3b+J5BdDRhVdduUM
	 xx9db5eJ7Wcmn87dGYVxXb0+Q2VOkUbxjx0MmAqn1bZeuScH3lnR5enAbk8Hr+ypnE
	 P/7utV4HIjCTHg4PueuoKAHvfgML48ecPngb1lAHSBdPwyGYMnlwuulAboXLz2ILNx
	 d2NVHlDLBD3fHeijnBp37e2bY5V0poADkIrv6LiAT1h28bXMDCQd88ljOCHf9LfyS6
	 SOGy12zp8DvmI3vIqJjuy0iF0hgnL2lHREkT6d/aZysp7HdsMKs2ZR52/6C7Nd1IuL
	 rsocSHbEy/Ovw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xe9Qs-0000000Cpz9-11Qk;
	Thu, 17 Dec 2026 12:13:58 +0100
Date: Thu, 17 Dec 2026 12:13:58 +0100
From: Johan Hovold <johan@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] USB serial device ids for 7.5-rc1
Message-ID: <ayPD9qZ6ZaCmU2Hk@hovoldconsulting.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/johan/usb-serial.git tags/usb-serial-7.5-rc1-2

for you to fetch changes up to 6793498c05deeb4a61ba325b83959c540664aaf7:

  USB: serial: cp210x: add ID for Kamstrup 1900 MHz frontend (2026-12-04 07:58:17 +0100)

----------------------------------------------------------------
USB serial device ids for 7.5-rc1

Here are a couple of new device ids for the visor and cp210x drivers.

Everything has been in linux-next with no reported issues.

----------------------------------------------------------------
Adam Simonelli (1):
      USB: serial: visor: add device id for PalmSource device

Bruno Thomsen (1):
      USB: serial: cp210x: add ID for Kamstrup 1900 MHz frontend

 drivers/usb/serial/cp210x.c | 1 +
 drivers/usb/serial/visor.c  | 3 +++
 drivers/usb/serial/visor.h  | 3 +++
 3 files changed, 7 insertions(+)
