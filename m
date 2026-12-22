Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983145;
	b=vBq4xrjqYCMoO/xsgd5fd+PB0aswUT48/tRGr3t+c2nffWawCNYaQhRbz4JPG6qkXGYL
	 gk8ByHXsDmkJ3CVDE/Q6RUqs5jSdrJ58EJKMei/o+Uiti+xuYXeJINvlmQja225m4Dk6U
	 zecEE+U743bcsPYpM4KoeGh4Q9FtxbYMIVI1zWScdwriekYREj7HvAtvOu846T3yHaOwC
	 089Oqh/Cr7uBKznPljOy6xQdesHtEsbb5hpdEC24oAqUXizcn8QiFVWcGbRyCL4WJNV9D
	 wsRD6c0+HdS+kjGOAyUAVtoXtmkGrcdyy3PKmqhy06Wunw4DhK1TVHTm9+OPqO4lSAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=7gxyM11zyVy0440k7W9kxg1b8IGDudZ7WiBi0iPjVew=;
	b=V6XS17R23gkBkwpeggd0mW4ifdP0UF6nMxOSIxAoP7/8FMWdzTDLJHAPvoSMrt/OkI5+
	 gr6pJhkEaSGc+RohMzV0hlI6UomGDMAvOBblsZtipFW7/l+Ivp2Ec4c9Xc26lMAV3rLZo
	 GOBAsmp1gJjEQTU5pbO8ZEHpYQ9hQv9B7fHoZswDOfYK1GV4M7yEFFSjrxqOZq7mWpyb/
	 2Rr+5eFs7QGf4DDHhssrNR6deETTzX0cpsSuunXkpN7Y5b8sNj7MaJEpGRgLBXNVxGr9W
	 gS17UECV5mxN8Szy4FqKfPskiet50Q3l1cBgSF1jy04KPgyHL1Y+9dICjGyEamy/rxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kWOSkvDr;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C13D606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 23:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C13D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kWOSkvDr
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4b37620eb73so1389993b6e.1
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 15:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797983144; x=1798587944; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7gxyM11zyVy0440k7W9kxg1b8IGDudZ7WiBi0iPjVew=;
        b=kWOSkvDrc4FP5GIwLKohVx6NMpRI81G0bK374avWkT4eu5gtTL5Uy5xBs3OZhocweh
         LSvHIJfx5vMYzWhbrZKZEbILNhdJ4MWYohHVHwuJyV9fvhurRobmIMXXA4Ar6oy5dt1r
         rTIEtT+pQFkrkdOhWdLdlOMDXGisuGRv+JTc+z3+oHho4LYLj9txmjE2dvD+jxqhxBqo
         rhjyAfXap/XyIRTM8qcS0VZh+yQjFkJCwZZB1gW4e3HI05uKiOCz3iFvGilSYaLwUIQx
         0yMlkMrlmytKixMm6HJaeTdChQz5E/wknHh6l28SJaeQyF1yd3ve1Ve2/eRwX91PrM7V
         NWmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983144; x=1798587944;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7gxyM11zyVy0440k7W9kxg1b8IGDudZ7WiBi0iPjVew=;
        b=DK+eUj/7kVfYI9Ziwr3WBCpAlvARJEKHwapGt7X31Eb5gmdX3AboTCsyzcxmrAC1M3
         4+VuLgXKbwAf8mjK47fzhumLxTjXzTgUzq5V/aBNK6UopU9exsBnk3tOrqwQElYrjEZI
         ejKfr+oFY1525jvhhQB/ni3m/cYOdcwuUMkO3NA1z6oO9BIuuspyWgFe+w4gIruwISlt
         51kU0funHIFdkwZLNDO9fxavioNce3ho+GwpF90uDB/pEQ6UyBeKaA/bOCEkpG6aH644
         2ZrXDzgbkWPPOv6BjwFP+16cbhcBXef+tI60IyhRQ1Lt6jgWeFGAnvaxt9DAguMPROc+
         MJlA==
X-Gm-Message-State: AB4q+uHdaHT1E0uQO3U/y0Bi0TeaMEJ4pKn2L6O0PdBzWuqICwiEn0mi
	VPwCWbdGp1O+oK7WC130HoOtx97JwrD7jNLlt4z3J8UAM1a+cbXHxkvCnoC++54zjYHSue75GdG
	lYsx3CKnDbl93rgaEiafANW2gL8LBwxiESnLfuFGCZcQbyJDO6lkXVofpE4b8g4ydQDxTn5MDpk
	IVP5lolPuIyb4NoVP+CbN24EjDl1zbH9wdLiClO/qzOKF8C01tTggcJouW27nBt+UT799RKCRu
X-Received: from jagi5-n1.prod.google.com ([2002:a05:6639:45:10b0:61b:4440:6db8])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:470b:b0:582:5eb0:324c with SMTP id 5614622812f47-589a31499b8mr3545082b6e.34.1797983143899;
 Tue, 22 Dec 2026 15:45:43 -0800 (PST)
Date: Tue, 22 Dec 2026 23:45:40 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222234542.3626363-1-zhenwenliang@google.com>
Subject: [PATCH 0/2] USB: usbmon: don't let a blocked text reader hang bus removal
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org, driver-core@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Johannes Berg <johannes@sipsolutions.net>
Content-Type: text/plain; charset="UTF-8"

A read() blocked on a usbmon text file keeps debugfs_remove() from
finishing when the bus goes away, so removing the host controller hangs
(e.g. "cat /sys/kernel/debug/usb/usbmon/1u" on an idle dummy_hcd bus,
then "rmmod dummy_hcd"). Patch 2 fixes this with the debugfs cancellation
API; patch 1 adds the stubs it needs when CONFIG_DEBUG_FS=n.

Zhenwen Liang (2):
  debugfs: add stubs for the cancellation API when DEBUG_FS is disabled
  USB: usbmon: don't let a blocked text reader hang bus removal

 drivers/usb/mon/mon_text.c | 32 +++++++++++++++++++++++++++-----
 include/linux/debugfs.h    | 34 ++++++++++++++++++++++------------
 2 files changed, 49 insertions(+), 17 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

