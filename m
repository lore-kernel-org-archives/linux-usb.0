Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970529;
	b=QqDC2s/iS1EFJeuEXpYuVucZaXQ4U7ir/kn8A+ZAkdMM83kBD26t47r+BLMT31HH+IfL
	 +FO24LGAyVlX6fPir025AaTQcU/pKBWa3ftGUWHGdP893Dw5aBxx5EFq0U7B4sfjTgTS7
	 VrXGptwp0Tq5+Tfor08W0MuH7pPDCEldl9SL4XWWCx92Chj81lz+HcnJV25ewvj+1DiL6
	 YJkN/cEFxIcBZcBtZ/0REynfu0Dzq6Pb8bXWnl0p3xYtVkD9yVuCLO1UZEoaD0eimnc3P
	 2424TuR0xbkH3MnJkQUylTUPPoqE2kIfzjmsiq3tgEmxNFWaQgloVtnzbbAt0YhkBeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970529;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V0IssI5mg76OTCZsMNkfCGsx0c8CcgZKybZEjv2iOdY=;
	b=zlgB9Pdr/1EGJBgLUcq2qaQkKTSi0pLhlTMweffvaKy/ebZDTV6zkReW4aap+66CtRls
	 p4oE7hcvgLpsU9HKQ29o8agmPPEF08U03ES7JIXxOBZkYz1O8sHO4dlnpuNgKl2AzHNop
	 bomYd7bSmUyntpc27G0zKWFIOSCGmjhPb08dxhC6QGmvAbIn3/4+J3aDNA82ZF9OUvYis
	 0gSaI1cXTVexmegFIlQUqq/+4k7XlqVpPIs1lSqOVmxJ5WZ1ZXanIJVS+wgPVhXSxdDq2
	 PPOEbxOYM89lqAixSjAvOgNzRqpLN0Dcc3MekSil2HEomYDX/eJV5zfq8ZJ3fNhCZ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PD9zCKKa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C5D606A31C;
	Sun, 29 Nov 2026 16:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PD9zCKKa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228DB1F00898;
	Sun, 29 Nov 2026 16:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1795970529;
	bh=V0IssI5mg76OTCZsMNkfCGsx0c8CcgZKybZEjv2iOdY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PD9zCKKaXBfbjsqm4Sued4LcecNKMZ9GGSjscMgVFw5yeDxR6LPTHwGWY1sr02xYB
	 Dhda3PdqvJdKkEssWwCAaKen1DNrdJ7U8UYzg15O8JaKetm/ROS1+uVgFKtRWG7BIt
	 zGktKRTJc37pQCIcdCIh8dDiXdoLHsFryh26Dit0=
Date: Sun, 29 Nov 2026 17:41:59 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>, linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [NOTE] usb: dwc3: qcom: .shutdown = dwc3_qcom_remove
 double-remove hazard on guest unbind during shutdown
Message-ID: <2026112952-brewery-rule-34ee@gregkh>
References: <2026112907-slush-much-3aa2@gregkh>
 <20261129163238.328412-1-felipe.infante.de.castro@gmail.com>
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
In-Reply-To: <20261129163238.328412-1-felipe.infante.de.castro@gmail.com>

On Sun, Nov 29, 2026 at 11:32:38AM -0500, Felipe Infante de Castro wrote:
> Understood, thanks. I will bring it up with the driver if it is ever
> submitted.

Sorry, I have no context here :(
