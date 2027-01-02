Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876246;
	b=NIw0xmFRpJnh2Wcv84cFuDoO0ZZwRnKeDNsYDpbFOdH1Ur4Tr5sHnVNY2fgjoFeOrQHd
	 tGHCMlff845OSNZmIVpQqvJVozp556KvOJjk1G/g9EYULB8p3+eyPdPEI1S7axfvz1dKV
	 7Jkk1KZ1jJe5pXyKz7tB/uhvhs8uRljYaLdsQ8GEyRwd8KU7xt7FXkSaM3olgSX1bfOyE
	 hTTePz00aLFooWIwggvJj+/DH/KzBRj0aDp5s6lpZqgfcFO2T/tfvNRBSOnnmzGTI6ELk
	 etfQxrqXIEyYJtNEe4id3/rg9yTD0UqYNhoojAhAeRmjIRVKAyF2tEUJxQXoqqaHJMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876246;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TpU52zdz5jRHlqTx8tlWyAp7w8qF06OCHZ8XvbAyUeI=;
	b=sOn37kHhpxfalmFfx6r9sPQOfFjyo28/xqROnDOda4P35+3fHcgk3qhWHO/RaAaq8U+x
	 qLYXCHHoMxsv/JsjYBA7qVEtseXPfhUZXRa1nFggTQGu8rWb5orcoA5RRZNp+DY1EwmmW
	 9/1B8NiDVc1M1WNtKJxpFjkmyyEJ+lAsonywbRnld4+cPVKcLeLU4ob31IIaB6w2BmZCY
	 Wtdh8lmDiok/usQx9haePMasv7RRuoYMynnvQbZavPSxUzgzBcVpjibqlAVlzvrV4kfXh
	 MjeW2xAVNBC45TNiDEiwUBlvreVpY65jPuT28LASLFrgcm+FbLO5Ix+fmUedyIf3MBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yr9LI7FN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC928606A31F;
	Sat,  2 Jan 2027 07:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yr9LI7FN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81D9E1F000CA;
	Sat,  2 Jan 2027 07:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798876246;
	bh=TpU52zdz5jRHlqTx8tlWyAp7w8qF06OCHZ8XvbAyUeI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yr9LI7FNZ0iBovGmdQYfO2YG7PurhYXoazwi/1G0Dil2vDIRt5cOtTL8WOuMMw2FA
	 2cR8iKq5hNKYJRQHJcj2MEtVf+srMWXDz3pvtc6iJg0OzzD2VhQs6DQJxa4/XqAysH
	 n6ZzUYs4crAoyTHEdcn+Ty4pROYy3cV7LAMFGaDY=
Date: Sat, 2 Jan 2027 08:34:55 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: composite: skip functions without speed
 descriptors
Message-ID: <2027010234-giving-triumph-4e13@gregkh>
References: <20270101160625.44487-1-bugs@stellman-greene.com>
 <20270101201237.4489-1-bugs@stellman-greene.com>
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
In-Reply-To: <20270101201237.4489-1-bugs@stellman-greene.com>

On Fri, Jan 01, 2027 at 03:12:37PM -0500, Andrew Stellman wrote:
> Please don't apply this version.

What version?

Please always provide proper context and do not use a LLM to write email
responses :(

