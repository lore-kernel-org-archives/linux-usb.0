Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897422;
	b=NsWMiXsQtulTW8R6lUIsqOEBnGqLTRrKGjLT+0QgowUXRV4ulJ/tKlw6bnag8iK1yXpS
	 M+V6OXIZhdwzsmb+bJM58Tl2xlYhWxsguzZ3l8jHOAFEG4/CXX9YNexMJ8XxaFeU6TOw1
	 39cr/HT4CYJwSPTEIYGl7wMSSnGTc1fN16lpvkfSsKSUhxhof4natBaT1fzKpKHLUnW98
	 RGjAOsH0hJBmF7B810bbmeVBWGN+eayLIVuHUPpBM0D6d3GuyPci2b8E6706UmTrfnRFd
	 FuFJ13g6w5KH/7mRrsNqmhczsXUuTAmedUty/Gnu23KLLpgrRhFmeNRGQ1oxmZYHZaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897422;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8tAWqi0k9DgnbxWVPTmZNtP19cb5/ANCMppSfR6pFrc=;
	b=PEvTGHUifN3Gf+YE2d2O2lQAtSXFSV1iPQtBcau3uDJMdf53gXSs1qR47u3YzBbtsnZU
	 5Zks3nVwx2vM9ksD0ojppZmMls7qB5AtRcb1zqH6fuIoc7/WhLO375WptENXkYpHQ2Rl3
	 svBeEUxkv42XGiiVNBOGLRsJh01Dnx1SaExsLfSyqwUL7ixUInURuO6rwb1D6VwYnDbEg
	 ohrUgO/qdpCU8bPlsv8kqIIF812R3XA63+UwcxOYszKoei0LAIRZ3hKMsZFygurjIAZmV
	 mXdz1JcFcPMjSqVqTOEPgBP+WVtzFzfhs9uItSuf9Rczfv1DYbujqErh8q1rs3+9/vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ETst3UCM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AB3606A6A0
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 10:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ETst3UCM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09E851F0092B;
	Thu, 10 Dec 2026 10:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796897421;
	bh=8tAWqi0k9DgnbxWVPTmZNtP19cb5/ANCMppSfR6pFrc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ETst3UCMGCRe8v1ObWs4vJ/7leOqbIGuWsg10Z+I4wikvc+oJ50gD+d8jU0Jvhrwu
	 L+49thmlnftpYN31i+ggz0fdrSOXXQpXLcKDMg1jJMILVLwlk0M5sQIpibWYS8Fxqk
	 Rfrivrex4TdUFlK0iH5KXbyVSu57856U9G+2CFhU=
Date: Thu, 10 Dec 2026 11:07:01 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Oliver Neukum <oneukum@suse.com>
Cc: Luca Cecchi <luca.cecchi.info@gmail.com>,
	USB list <linux-usb@vger.kernel.org>
Subject: Re: lost patch series for US_FL_QDEPTH_075 quirk
Message-ID: <2026121042-prancing-dreamt-3db1@gregkh>
References: <adc4a3f4-c96d-41c9-8261-738d3c7e6701@suse.com>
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
In-Reply-To: <adc4a3f4-c96d-41c9-8261-738d3c7e6701@suse.com>

On Thu, Dec 10, 2026 at 10:48:24AM +0100, Oliver Neukum wrote:
> Hi Greg,
> 
> could you pick the patch series referenced here:
> 
> https://lore.kernel.org/linux-usb/20261009081225.304319-1-luca.cecchi.info@gmail.com/
> 
> respectively indicate what is missing? The quirk it introduces
> is quite important because we do not want to disable UAS
> for devices that only need the queue reduced.

Odd, that's not in my queue anywhere, sorry, missed that.  I'll go pick
it up later today, thanks for the reminder...

greg k-h
