Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330470;
	b=ZBM1dSqwP5z746mhJFnf2ueqQo8+lGr5CXjZUHV4RKtlQk1zN4pPEnZhnsNJhIsWaHkn
	 90vWTbGzszJL9dJgyohmQX1qHNMRxZjOKesVPPQV39OaODNP49WAAojQzBxlOOJ+Y3eoF
	 6p46wDuHZxAiRvY3zHjlkT1RgDUiWMQ2jdC498JX8kV9AIwNQNJBJTzlHWtp0W7YIIyjg
	 2k20ydvKfSvWNvhMbiJJ/gXoYFfdy3uTPc8kvKCc9tJEZIFRUpqoabuL61wzD41ObjBc8
	 3AHMsgbvq1ZqO3ZQ7Ows1VwTeO3FyWKW4ujJqKGSczIDnShaINcM3bf3CT0skxuun8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330470;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u72bWNuxDdxWlF+Qv9WN1CB1nEIr3AGiKdshInxlAfM=;
	b=dkH77122zbRp0U2szCCmkNng/U/nRlNbJGpRCVJWHcp1J8T97qZuGfOpSTpzL5rUEGeY
	 TMsTA2OGRP+48hTlU6ZmZhbbWsCL+lmrQOvQfC+QO3C+Hs7qy9qhYawnI8w2HHMDWlv8b
	 wvyhbBpKoeLbeTfdAXysu/bXXVN3THI8n7+I0jGlSB3XJ8vkgJKkPZs1Jpy/xAEj5BUZo
	 jG2qkqevepaUoVZP5iTo2T3z7Yt/Ltyh+R6alAAdELkHPUt8XehA90BlWi215QLKIsg7O
	 v0eaUGWNP3FVc8kh8XWvTmICftDjtVzArrkW4a/WixAuOMy504+f5r/JM2XrRRYTfQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EveI52nQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A75B606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EveI52nQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E35901F00936;
	Tue, 15 Dec 2026 10:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797330469;
	bh=u72bWNuxDdxWlF+Qv9WN1CB1nEIr3AGiKdshInxlAfM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EveI52nQQu47nqY810TtPp0fddUreDXDqU8Ac3UYB2IN+zrN/DjXrWPMRFXxBVDVz
	 hRuioQM6Oze1n/WNbhD065DAz1hk10cTnOtgNWQBe5g+xBML/3nWFTiLFVxL1SG81w
	 x70PPCRXKpDcu2l3J5aOQedHuZzqgAKf1MMWTbkA=
Date: Tue, 15 Dec 2026 11:15:02 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Mika Westerberg <westeri@kernel.org>
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>, Lukas Wunner <lukas@wunner.de>,
	Andreas Noever <andreas.noever@gmail.com>,
	linux-usb@vger.kernel.org
Subject: Re: [GIT PULL] USB4/Thunderbolt changes for v7.5 merge window
Message-ID: <2026121554-gnarly-blank-3f3c@gregkh>
References: <20261215082309.GA537374@thinkpad>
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
In-Reply-To: <20261215082309.GA537374@thinkpad>

On Tue, Dec 15, 2026 at 10:23:09AM +0200, Mika Westerberg wrote:
> Hi Greg,
> 
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:
> 
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/westeri/thunderbolt.git tags/thunderbolt-for-v7.5-rc1

Pulled and pushed out, thanks.

greg k-h
