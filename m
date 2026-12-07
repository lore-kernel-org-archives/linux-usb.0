Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667277;
	b=PjgsJtx8qvV4e4ioFUMVtSwlFVr/a0r34SbKFMkjl+Sqzw3YvipJ1opgWM4nm7rP4XjF
	 EEYK4Y5pBG2jGVZo3CV3/YcTpgHfyCQ030U9E86NtVIXVchITKr0GUAEf3P2kc9YbjLFA
	 rDNczu48uaHdEd0pWoQSeo7b0cMHurlbCLjpmpYLn1fKEWRTBgZeYCqMnTWZ4eOzPudMO
	 3v8p4bCOXSBPpXYZ+EnVsO/mFR6TzqcQD7F0wy/dcX1UXv6amsWUydFMFweYi/qpf8vS5
	 bkiBChc81wmUQIVSr6zkoJtVUwKxD0r0rf+g+0XPwZ3/xqHhFnIWLdiLU0YV4SSaAiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667277;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=AygHNwnpM62FrmmKOjNlsDebSPcwB9jUthpMTVg/R18=;
	b=xPEsMLJdsSaU0+awOMVlNHlh9zNWSrOqYEkCBsQ+ed+ZhNUL2MmEAGLplvBwRLvsMzRi
	 wOslPezGOim2mMXCFwWd7fwFTUynj6MxDk48t5KbF4Zq6RdYriLZ1gk2NsNjoZVTzadjQ
	 c7cmm1rzRv2FM7pZz8ttdunbEXB4CEsTDBTIDBOa5A40Nu35OMfHv2HMMBQcGn5VxWQLQ
	 Ia8YR/XJAmB+6yk3LoiIpJTAYYWL2fQuQY+ldJwy55jjKLCrundL8GFzF4Moq7FVj9MdN
	 QkTF3wflzgkt45fg+nHHS/Hz71x9SH34EabRhjrv+oQ88xv/o/eDsgyWFqKDQovikuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tqsc7WCE;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D279606A31D;
	Mon,  7 Dec 2026 18:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D279606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tqsc7WCE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=AygHNwnpM62FrmmKOjNlsDebSPcwB9jUthpMTVg/R18=; b=tqsc7WCEqOTN/2/b4LuwMviazX
	R3ycCJwGNUeCzABM30lycZrE+zO0PCA/ld27aLBdKre8wN6gP3XSa8IKhsM0oaUdSC8I4VpCi+UGp
	gFQgyXBvKilRKhQDxqK1d99A05IKmPcFU92jHazUehsNDy3Yi9Bkuq4jvNG6k8Dq0qx8fCspdhUmw
	kGjiUZ88pqJzNZTXUA/c+bY7KJiS2C+IYSaHT4ie6/YBtAeXkcHxHjunmt4VlC5wLtFsnmXkNK5XL
	h5DjZ+ruRLdrgCTRKu1MfQyl+bbaTLdH1EXCLaiZvq/qFHLXcTsri6sCsAZNRjAEg4iq1O5MLC3re
	j/Ir0Fhg==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadEM-00000006qiY-2vAn;
	Mon, 07 Dec 2026 18:14:30 +0000
Message-ID: <5530708f-04ca-4248-9a78-9414aa3c546b@infradead.org>
Date: Mon, 7 Dec 2026 10:14:23 -0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: linux-next: Tree for Dec 7 (usb: kernel-doc warning)
To: Mark Brown <broonie@kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 linux-usb@vger.kernel.org,
 Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Thinh Nguyen <Thinh.Nguyen@synopsys.com>
References: <axbzbym3ZoxD150q@sirena.org.uk>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <axbzbym3ZoxD150q@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 9:57 AM, Mark Brown wrote:
> Hi all,
> 
> Changes since 20261204:
> 

> The usb tree acquired a conflict with the qcom tree.
The usb tree acquired a kernel-doc warning:

WARNING: drivers/usb/dwc3/core.h:1462 struct member 'skip_phy_init' not described in 'dwc3'


-- 
~Randy

