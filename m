Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998505;
	b=XcFJwBZend8OMpkV2+lcpG3KVcqkOj90WrhPNQnUegz6abfobXN3tAxrXfN/xuH6CET/
	 7kBiMrnHmtvlMUNJu/Gxgrv/QO3PshPtsmdxSItjnChw56Wk9cM0BFHnzJfnpVn2CsrFW
	 +02VuRSj82AYkmsZkjWrleccgNNdScIBaehOKyNjEnH8abWUY0DVYqU6GkTctzFoE205V
	 nROnVl3KYG5SZs0zxhlrFezAqsoN7rmw9cCwR1vvRicsaIVDGrWVWaSBRANdtpCOsargB
	 FcvkxFcjO5huoY1A2DE1rkbeO30cz0YElpAkowY+mDRd05Rv0ki+ejcPpSrCcCLEy6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998505;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XI+sMkpf3FNytxA/sWKc4xCXpBvJxvBn8/vPsLDs06A=;
	b=ZfijOLfxb98UsG9dAgHbdbpAOUH0YXTKPtfCDpX3F5SneewRPjRnBgi1PEyPPmKDvrM/
	 ZdhyXfVdwoPeg2pqkSMjfyhBzY9phNv45pS640ZS0IV0cCkdXr4u3EgxFcoXVwi0Pb5mk
	 Axd6Jas1xPMNc1qbQ/aDkdb1BH3PH4XdvuPpX3+IPMO4jbPmO3r4y9QnlnfL8pLQAkIHM
	 r2nA5l8kQXvEKpMaNfGxU/rpu93oNFYefmZ3N63frxTlccyNi195hp0vceMal47u+0bf3
	 F5cZ8jUHJeAndgQI6Z4hqLSX/UqVrUPgdgJj0F03KVpP2q3i8tb0EkEPeVjEJSWZkkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Zmt/vsmE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDF6606A329
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 14:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zmt/vsmE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150191F0092B;
	Fri, 11 Dec 2026 14:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796998504;
	bh=XI+sMkpf3FNytxA/sWKc4xCXpBvJxvBn8/vPsLDs06A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zmt/vsmE72EUPts+UeLAQ2d4VTkIKcw83WfA6m5paa1SOifNz2EzODHV5uTevLozV
	 EMw2m2Wkgm2ugquglEhglN6d1F+74UM5mYAsrGYGw/YaHQXm4uCfpB1lQVfPcRCEhO
	 5fI6RJ3Ds/BKdkRT9hYQJQrIwoXtdhuB2Bi/jLxo=
Date: Fri, 11 Dec 2026 15:15:02 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Ibrahim Zain <zeroxjacks@gmail.com>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v8] usb: gadget: f_printer: leave in-flight requests to
 the completion handlers
Message-ID: <2026121118-postcard-trilogy-1441@gregkh>
References: <179668897404.24219.9430274615838262356@gmail.com>
 <2026120849-revered-scooter-2c67@gregkh>
 <2026120812-confess-perfected-e348@gregkh>
 <sashiko-outbox-255471@kernel.org>
 <179670987917.958.10145658306122598159@gmail.com>
 <179680185898.1194.13769482070931973403@gmail.com>
 <179680567992.1004.14262150868155534676@gmail.com>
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
In-Reply-To: <179680567992.1004.14262150868155534676@gmail.com>

On Wed, Dec 09, 2026 at 10:41:19AM +0200, Ibrahim Zain wrote:
> This is v8, generated against 36727e33dc6a (master, 7.4.0-rc6).

<snip>

None of this goes in the changelog text at all.

Take the time to read the documentation for how to properly write a
changelog.  Delete ALL of this text that is obviously written by a LLM
and write it in your own words.

good luck!

greg k-h
