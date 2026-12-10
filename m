Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893133;
	b=Hk2GnOyBP7Abk1pN7/ChbvbroKlxgkN4HcKuc+fhawG66wW7YtNgWRdJOK/znwJvy9k9
	 eWDN1+OXlw677LJLd0GQSF0+F4Xd2m3peUOp4dTLoIHtzxzpI9mmkTBNR4LVPifvGZkIX
	 QOks9IgKW99Otrn3takS3nmONtn67h+NvVLSvHQMk47PdeTeTiXWXhLxcDCMffbafqv1p
	 rfglcJUmsy4VJIrJg9m+1WJRGWKXeNDFD6803lTK8/sfY6ZsVxoJcU2hLsrqQqSt1ZOvi
	 2vLj+E82HBFQ/WBTbuD/M0INeIHLa3n2fhrRBWcm1tpIfGv0tK8XckXlZ8XZoBap88Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893133;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=Zj88tSmCPKBP3M2YYOiRMK3geEBJxC75rsLU7EdxD+IX4rc7WXeGbT9PhakVJt1aHLB9
	 Mpn9QpR4ojscA4/krY3AckJ8+4UwTqlsdrqiu4S9XoC2E0JSwZw1QfGUY6dd7Jww6kM7E
	 q04EgozVmoTa0ejl1YQaW9rGJ1XWDGo+OmDlUuh2rQuSqxPS5KfyB4gdYqlXhODsSp7NC
	 dKIOD0K8Ow6q1xqFVEHYXaaZFm0FiLpP3lGmVppN9UqyIz1Sp93qNkizPd9M5c5lDeTWa
	 EtS5YBVxbaBtgNBZHDEMzv8hQCqZSwoIdxrd9lWlUN0R+yjcSe6djN6wtU3Kc0jx7yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=utwizzdt;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=MLkwi8ZA;
	arc=none smtp.remote-ip=23.251.234.2
Received: from e234-2.smtp-out.ap-northeast-1.amazonses.com (e234-2.smtp-out.ap-northeast-1.amazonses.com [23.251.234.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113A9606A329
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 08:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113A9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=utwizzdt;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=MLkwi8ZA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893132;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=utwizzdtWCgrNjKTck2NrC1Gmd4qkLGXNHpmmvghMdGdfbYPdDGLqy+pTZ2fsA1I
	+LRQjL1+BQnC7Pljp0LdFXZYRWKfU2zt4fPTQQq9RkXQWAobmqedRrCas2s71dITlnT
	HZsurkKKVtvyGHBmSbYJKrlmn4pcMHJWOnXcDTE3NvrbldcIu1gFbenWqR2NmdyIB/h
	8+v0LKyt3XrWL8AXVDuZQda3Vf0U8s8Vvd9ejNsF/G/2G54ME0BRSHEXbFzkL4t5jeC
	78eeoJlAWTDIdrJtOj2A0BNW2f4YlbeX4NZyCPMu93FH4elxrgtl0h62tSqW+aAGBE3
	f+bjTiISSw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893132;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=MLkwi8ZAHoeHX2W9RzpFWDXVnDQGTDTWzEvw0CONGuq5aCVZC9cKRwboljoMk94D
	WQEgKNqHfaMk3ZdEszWKye6OVg15OXyfgPoWHCE9MW86KZg8h39i3xmAEuV/FmQ7PMa
	dUxA+oqdT+cw2+RejI5awFcxf8UINWWc9rjOSzDI=
From: Customer Care <care@chinamailservice.com>
To: linux-usb@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8D?=
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f2d4491-ef410f5b-5ec0-4099-a898-c0e4991b5e24-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:58:51 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.2

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8C
