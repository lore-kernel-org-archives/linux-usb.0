Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505785;
	b=RK5zov/abJEas4KxidMWoQqbLIQAheommSo+r+I0tpNSzDWc53gjSckGgC+PnUAmkTfF
	 mpBaFe4LefXp8PjEecAt/pc2XQn+ITl97lPT7DvQoAiXWNoSvnup7ys0cT+kWUz1mfEVU
	 BD0lQ2rA3a+IvAvUmiDHJCiimh0qpx7No7zA9Ev6bNc4MjQHDjpGfP1FfYtpbD+9GdAi2
	 2m1sA0rUd88UERB6zyRxPrNxKbVQfpjgmjzCXQBO5JkEOf8OWCtwv2GLMoYMqIzB8VYYI
	 mbsvaFsF4Dd8aTyJl6YDFm+Ghin7zCULmtPQqlIYTjJr299029l6NclAzgTRdfYzWuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505785;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=DU+Y0lox0JmztGrpj7v4ZAz3SG7SEDmB1gGPA8d336g=;
	b=ILFaJptKdmZUc18M3Qv2tyX/UUjZxNRE1kzcWZc712cjET8z/9CswhWsmXHwByw0887D
	 uBqEMv582MxNUqKRftoBDAQM6r/4emB5Gt/q2Chehyyb4a5ZgT5oCNV2XzoAQz/a0LU7i
	 xZ9mZi4E/PO/Vuq+5ECDUsKjvUIKJy7FoLeZ3jUoCYdB8OgzyP0E8aPr5BAJ5Nj/FqRvS
	 1LBVM4m2GYMdZgOwhumXBEfQXPZXJWo3Uqy3GFw8GIrhzyOjJi3hkvRfrFb1s7OfEqwpW
	 myg59EPlEqmnZqxB79Jc+nqGRM9lzd547wCyRVgU4yyAtCDX/thmqLU4JcrjsqxXBuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klTZ083u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36168606A31D;
	Thu, 17 Dec 2026 11:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klTZ083u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18951F00936;
	Thu, 17 Dec 2026 11:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505784;
	bh=DU+Y0lox0JmztGrpj7v4ZAz3SG7SEDmB1gGPA8d336g=;
	h=Date:From:To:Cc:Subject;
	b=klTZ083uvc1ejBTiVg+KXZRv7cmFeds19VUGs9MjLAMHHR4LJr80e8kyAh5hH9BP4
	 zZc0c25ENxNECZNX7BVDr2ALpR90DGcIr8fyBYHV09kdmve6Pg6ccHo4kQDeyfSjzh
	 mag6W6LP+8z2UGIkmvrFh6PehzEBxayVNB/tKRd7DKQKK4dbTxZ6MrH9Qbn0BMRdGn
	 a6xNLCUgVKLLsQot4Gg6W0l++3ALEVFijsEUEvTbkIZFXFvgbEeiZrf6TzSSBpE7FA
	 MW2ubU7GgEEFMiA6BMmQG+7yrEJgdz+zelu5boAkuP2Ju6T7XGmWCyXHeSDXfKiXwC
	 DtrBaOzkbdZKA==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xe9Mk-0000000Cptm-02sJ;
	Thu, 17 Dec 2026 12:09:42 +0100
Date: Thu, 17 Dec 2026 12:09:42 +0100
From: Johan Hovold <johan@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] USB serial updates for 7.5-rc1
Message-ID: <ayPC9mJ_MkcjXEwE@hovoldconsulting.com>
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

The following changes since commit f11fe7603df07fbb9fa02b0d385c1696c87a6dab:

  Merge tag 'usb-7.3-rc4' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb (2026-11-16 07:55:02 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/johan/usb-serial.git tags/usb-serial-7.5-rc1

for you to fetch changes up to f5fd97d3c99ff17af9ab045d5a007fea4e922767:

  USB: serial: oti6858: restart polling after TX allocation failure (2026-11-27 14:15:40 +0100)

----------------------------------------------------------------
USB serial updates for 7.5-rc1

Here are the USB serial updates for 7.5-rc1, including:

 - io_edgeport: improve DTR/RTS handling
 - io_edgeport: switch to synchronous (bulk) commands
 - oti6858: restart interrupt URB after unlikely allocation failure
 - sierra: fix runtime pm usage count leak on resume failure
 - usb_wwan: fix NULL-deref after unlikely allocation failure

Included are also various clean ups.

All have been in linux-next with no reported issues.

----------------------------------------------------------------
Haowen Tu (1):
      USB: serial: oti6858: restart polling after TX allocation failure

Johan Hovold (8):
      USB: serial: garmin_gps: explicitly stop read urb on unbind
      USB: serial: usb_wwan: handle urb allocation failure
      USB: serial: sierra: fix runtime pm leak on resume failure
      USB: serial: io_edgeport: drop redundant sanity checks
      USB: serial: io_edgeport: drop redundant open sanity checks
      USB: serial: io_edgeport: deassert DTR/RTS on close() and B0
      USB: serial: io_edgeport: replace atomic command allocations
      USB: serial: io_edgeport: switch to synchronous commands

Thorsten Blum (1):
      USB: serial: console: use isdigit() in usb_console_setup()

 drivers/usb/serial/console.c     |   3 +-
 drivers/usb/serial/garmin_gps.c  |   1 +
 drivers/usb/serial/io_edgeport.c | 183 +++++++++++----------------------------
 drivers/usb/serial/oti6858.c     |  19 ++--
 drivers/usb/serial/sierra.c      |   2 +
 drivers/usb/serial/usb_wwan.c    |   9 +-
 6 files changed, 71 insertions(+), 146 deletions(-)
