Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628958;
	b=Cv/mvrCOgGnbSqmUK7dxRawOIfJTqGW4SFnK0wSi5akmJo1IIqrIqOB5NUubmz48ojUw
	 0qdRP0ELJNKZHB9MwYkI87tGz8ASxfBYiKONm3ywKPyeSL70FEy1FYoUpFcqVGQThGHK5
	 2o6eoJpVqXldBpoZ/VUwxkI9dC8hmQWxFFtc+5MODe+XtRSHP+0i4RfJVIaHTlFbl9FZA
	 wqIiJYQsuzDY0jtOJvjlSTmrsMv2jdmmuAGqGNqht5LTivGnnOIQerqW0sp6yg/FgngSo
	 X2rBZNZK8H9ty2DsZTJDIZ+WKzcJorUc+vDpH7vOTrQhuef9KW/syl5i/puTfidlYNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628958;
	h=DMARC-Filter:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=0wJGRzsnHbbf5fcEcC61L9GQdOyzqFhW9sbePtbnRc4=;
	b=B9FFW0zpQpqVtv6cNnBRBZkcO3XtakVu+Lqhs9NlCs8FvK+BidNL1eYVPAHR3sqrJbeC
	 L0e2Oxyntu9rtp74wVrJf0YhGvd67rObpiP1SInzrvXxJaW+aedLa3DxNOxp6iZ6Cyxdl
	 OlbxfmiDlVV5lonXNXBoSFXZBee3u8kCNdHV/FPv7hb4E7IGLrFvGNUd3ULvM4777eRIY
	 v+LRFmOV8DE2/WUEa/7Bk+q4IrNz13XDEoIHs0J6swMSY4quw0relnPnmhQnB3KZg52iG
	 NEapBt6LfUvaMnbc1feU2tQjOUtFIRhwsXZZb4iJu6Xg9lak0iPbMZcwqGAxGcgxVWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=korsgaard.com;
	spf=pass smtp.mailfrom=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=PwrfWDko;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F2D606A334
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 07:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F2D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=PwrfWDko
DKIM-Signature: a=rsa-sha256; b=PwrfWDkoauh1j+b6i0FVWLdtXSgn6m6oJ3xK5fLOjpjZm2dw5WBmHj2P0Kf7fb+voZCVGsFdB/celsZjwsIK+jm2EBnUTY8eYdLwoStztePcpxSWwqty2uNGbCUFVJCwhb3luWeLqqCS25i3PHaWTYMuvGNJtyAP8TCDHos5gah2wrY8wR+8TgvhJlS8t8dscI76cd9OylKhlBfGMExF55/uVGjlz/kyD376bF359x+DKzSC9zEtGYxI/pK6Q4xUXnKlFM7ysIv2F4plX8/FdPL6pRu6XgrkNnk9bt1QCZvJVjkv3HNscGe23hpJNep9uErU7u65AYOPqRioyRr7vA==; s=purelymail1; d=purelymail.com; v=1; bh=aEMk6TLHoEb+QtSQJuytxynRSGay41UyAadXeoXeqbQ=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: linux-usb@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1064070022;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 07 Dec 2026 07:35:46 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xaTGC-0000000Exu6-2gMN;
	Mon, 07 Dec 2026 08:35:44 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Sergey Shtylyov <s.shtylyov@auroraos.dev>,  Jakub Kicinski
 <kuba@kernel.org>,  Simon Horman <horms@kernel.org>,  Paolo Abeni
 <pabeni@redhat.com>,  Andrew Lunn <andrew@lunn.ch>,  Andy Shevchenko
 <andriy.shevchenko@linux.intel.com>,  linux-usb@vger.kernel.org,
  netdev@vger.kernel.org,  Andrew Lunn <andrew+netdev@lunn.ch>,  "David S.
 Miller" <davem@davemloft.net>,  Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH] net: usb: replace GPLv2 license headers with
 SPDX-License-Identifier
In-Reply-To: <20261206221614.307652-1-enelsonmoore@gmail.com> (Ethan
	Nelson-Moore's message of "Sun, 6 Dec 2026 14:15:58 -0800")
References: <20261206221614.307652-1-enelsonmoore@gmail.com>
Date: Mon, 07 Dec 2026 08:35:44 +0100
Message-ID: <878q21zgof.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

>>>>> "Ethan" == Ethan Nelson-Moore <enelsonmoore@gmail.com> writes:

 > A few files in drivers/net/usb contain GPLv2 boilerplate text in
 > their header comments. Replace this text with SPDX-License-Identifier
 > comments.

 > These changes were largely scripted.

 > Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
 > ---
 >  drivers/net/usb/ch9200.c | 6 +-----
 >  drivers/net/usb/dm9601.c | 5 +----

For dm0601.c:

Acked-by: Peter Korsgaard <peter@korsgaard.com>
 
 >  #include <linux/kernel.h>
 > diff --git a/drivers/net/usb/dm9601.c b/drivers/net/usb/dm9601.c
 > index c8e0f8868210..1b42dc323124 100644
 > --- a/drivers/net/usb/dm9601.c
 > +++ b/drivers/net/usb/dm9601.c
 > @@ -1,11 +1,8 @@
 > +// SPDX-License-Identifier: GPL-2.0-only
 >  /*
 >   * Davicom DM96xx USB 10/100Mbps ethernet devices
 >   *
 >   * Peter Korsgaard <jacmet@sunsite.dk>
 > - *
 > - * This file is licensed under the terms of the GNU General Public License
 > - * version 2.  This program is licensed "as is" without any warranty of any
 > - * kind, whether express or implied.
 >   */

-- 
Bye, Peter Korsgaard
