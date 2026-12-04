Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371858;
	b=fsJy0VuQlt5l0FH7xoMnumj7978XZhqs0cgj4omz5F54xC9CecjoFigjEXUNUyVGD4q9
	 DMJ8OPw9aN+H9Czg9AnQECixMYG3qM6BXs74ODMkZA+DbJ3UTI1sGHMzXs89fag+G7AV5
	 7gztGEsg1r15+owim4OHvN+hFk74clE39fHYywFfYwOBxOuGEGLVUiSy3VhbyYKafSZql
	 CllSg4xfWovOTM/zuaLm6oRmkDSwhgoLG9GCELW0m2uM8WoD62BtXA37PpFIc9JMdsBPk
	 sr5Q4oxZgaH4+HwSAnBmN5W/CqkIoZ9Wvqwyux5ImW4MYYHhTxtBRhKo1aq+uO3gFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371858;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=onCXllQZE+UyTre0V+0/iLGzmO7luwePOzbg7lhaHjE=;
	b=Oo3JXdEsDxUoly+ZGInwPjreq1VMSab0K9sn2e/aGMi795ylEg0orj4gmySn3NzoCxsK
	 +WTU8YAo9IggubUHbZSu6dpouwJzE3vj+sKHntLCAx7qU/tgDCIKvtoWV/W4f9Y7I/MIu
	 q2gMZblsM0O6A2uzZKNC5IzKD1P08rdMkPNgDlSS6NDHhdNnFBQQDc73I5RAVyyBaVKud
	 zTnQdoi0Up2ub2f2ENr4LMMyrsdGZIxN7lZRUAB1+syBMCVqhsHGQ8nJGeC0lvK8gqqXm
	 EUhi/jfIsYsYoY33cYPeNXdfXGoeOJ9w5beL65NjZKG5uEJfBgHvOEhdd0NSRe53NFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vgzPZe31;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423C3606A32C;
	Fri,  4 Dec 2026 08:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vgzPZe31
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 874A41F000C2;
	Fri,  4 Dec 2026 08:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796371858;
	bh=onCXllQZE+UyTre0V+0/iLGzmO7luwePOzbg7lhaHjE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=vgzPZe319lU+FdeyrOYjJFdBMisTLsdYqF2I+FEIigcEsqeN9925R9C3b6TJkTNbs
	 AlDBsjtBOPfm0gj4BkjNXNSGnunHlMaKvzhte9q7WZjk8BC+6xdeYU5RYD+IVC1+Ui
	 wYkQo2bySsw7l5iuK99AQZmxMJ7EiAR6onsy9c2U=
Date: Fri, 4 Dec 2026 08:58:25 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Yang Siyuan <hsyysy@163.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	Freimut Diener <freimut.diener@posteo.de>
Subject: Re: [PATCH v3] usb: phy: generic: request the vbus supply only when
 it is described
Message-ID: <2026120440-partition-darn-c75d@gregkh>
References: <20261120233922.2691166-1-hsyysy@163.com>
 <20261204040740.494080-1-hsyysy@163.com>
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
In-Reply-To: <20261204040740.494080-1-hsyysy@163.com>

On Fri, Dec 04, 2026 at 12:07:40PM +0800, Yang Siyuan wrote:
> Hi Greg,
> 
> I see this landed in usb-testing as dfece7fda33d ("usb: phy: generic:
> request the vbus supply only when it is described").  Thanks!
> 
> One small thing: the applied commit carries the v1 body, so the Fixes: tag
> and Freimut's Tested-by added in v2/v3 are missing.  The code is identical,
> so it is metadata only, but without Fixes: it won't be considered for
> stable.

"Fixes:" does not mean it goes to stable, please read the documentation.

> If it is not too late to amend the commit message, could you add them?  If
> usb-testing is already final, no problem at all.

What exactly do you want changed?  Want me to drop this one and you
resend a new version?

thanks,

greg k-h
