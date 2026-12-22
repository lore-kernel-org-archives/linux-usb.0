Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926507;
	b=CzdF/Ns71/aF2/mA351YB45F2jHQZ+MjSnJ/+EMQFgo6hISLCkXoKq59C8r2FEdJ6SDv
	 zDC0LUSvOpomjzBxtnhpc15OOsekVbe/IasNqgeyCjQhEwN94Xa2oCjPjMB1SHPDTiDop
	 7YSiB2M/+qlwUMxVHgbZufBFrPKD5eHWtlEUN7EqyY/tx3u8dEeSBjQ33Pu7UgLXq/TnQ
	 OZl54Mn0NMEs7FR5/U2fogw1lBppm4B21zSZZ17a3bKHSy/+HgPigX1hs4RJObLyRjv1S
	 E+wROEQLSgb0kAFe27//1/vvJScx++I+SKGFG+RsKWsnmugkv707533tdwHy2BfjxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926507;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UO1PZB5F7s4t/WBhnQhhpeIzHmq3jVhti9Uq6xHDOC4=;
	b=O4QNN0mWNIpgSMSAP1I0yez+Ma9x6sWqoNvqlvMkGSFma5n5RgBfOvlkhWG6fb8v/AsA
	 NMiJYsDGIDeCnlcyOCmou3utmJ8XD3OFTnMDZuIeMOhnTTGuPMjb8N1ojZJ9gAkj0TDNe
	 vBWcs0QDfvAQCgZ6yq4GtPoVEXw7CpAOwP/OKHRgetcXx8YRlnInPk5BVNSINlOd9gHam
	 f/DHqWHJ/3kueueqZRK8d6mK30O3X31vRkcT1eV2Ngd/D/yLrmHyeR1Qg1eem/ebVxuQy
	 G2dlKn54LwFd852Jc2QbWRFF60v4m+hX4snHbN4xZIEzmuRpSyXQy+NGS7XEubviHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="gN/3jf8W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D089606A337;
	Tue, 22 Dec 2026 08:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gN/3jf8W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC0F1F000DA;
	Tue, 22 Dec 2026 08:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797926507;
	bh=UO1PZB5F7s4t/WBhnQhhpeIzHmq3jVhti9Uq6xHDOC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gN/3jf8W8GSAuD7QgaD0utM+yER4DtQGy3nUBrqWZwwLYQ4Sw1CIyNhdZvgNYkgah
	 2ARZkO26hFOIiW8xOsCdhPI0R8W03B5/DyYwwjk+iQSPOs2vTmHsDl1RuqwrIBq//M
	 cRNQOL4bkRvw4z7DRuH5/2j8P3WuxX7vTW9D2vgg=
Date: Tue, 22 Dec 2026 08:52:30 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: misc: uss720: release asynclock before unlinking
 URBs
Message-ID: <2026122208-handprint-awning-77f3@gregkh>
References: <179789966362.243262.3902460585785971597@whu.edu.cn>
 <179792231622.288180.12695664051143732518@whu.edu.cn>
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
In-Reply-To: <179792231622.288180.12695664051143732518@whu.edu.cn>

On Tue, Dec 22, 2026 at 02:51:56PM +0800, Keqin Zhang wrote:
> Hi Greg,
> 
> Please ignore and drop this v1 patch; I am withdrawing it after catching
> two lifetime/race issues in the proposed fix:

I'm just dropping all of your patches from the queue.  Please test on
real hardware first for everything.

greg k-h
