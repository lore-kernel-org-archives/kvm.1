Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849577;
	b=SxFK9kRDgqiws46w8vMfqR3UnxpxqWc/33nmVI31X7BXLJKk7N+3CTwySc08LzInVp0s
	 /DZEFmB330c8y3raC8ol8fTSb/Vf7ZJhtz438F+sqQKfv0I6l7mNgb5M795s2QYMHq0XD
	 2xICVRslSVrAALX78GNUQ0GvMnuG9iCqQwIoepzFD3aWjxSWNEZh39eI0BAIdPUkvpl2z
	 uIlKtineBX4Ef1WzJqgpyS7N0dkYcbQGGKLcktD2QuLnyn0v+SOzx9qzdVzFj5/9LSKCU
	 6UkSjBs/360ySEO//ljzrwGW0ulkC2c4NYSKr6Xxd2wHH+JzBnDBWSGCzjA+WrFepdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
	b=ydM3E+Iy5KbjMTEi4oCjYErT9U4PVEmqU3I9ZiXOTJiQax/G7HbdiE8/JflPJSSXLEKB
	 EfmqRr4vyZ+utHUfdXQZgzwNj93/ybGfQv7u+bR/haERtoeMMquD4ljNIFNVCvjaypbep
	 IWLsZwQ0+a3c222nTv4vq+Zm/BCwShNpZZrvsaIR3YJmTyv79Cy9OQkgRdyXHUXD4AMHw
	 cmln0nz/1B+EH744YIgEDz9LisBbwTXVcFW+93dR1oK6s7DK+N9HIDZTI0EMwWPhxs6zZ
	 G3H+DkkiX1jcDzV7urTSYysDGXr7/AoY5FStivgr9Ydc0gfo5vXsrsKJj6X6d4MDzZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D69606A682
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D69606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso414532137.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849576; x=1797454376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=ei6VN6teZqQzEGmRL21VlQjZT6EM8MswN1/YwmurYP2U8+xR8qDFKzftrZngAcVvmI
         3tnvLkCKKdY+aAI0vUg6+ojzdvGpjwROzQDQ4vtPhP2n+Qv5+5a8q+ek/jKragwDvgSj
         8nOrPVe00+7p9cC9wCI4mRhd1LNrKo377ncVOmEK5i3XoNb59j1svtqzFyAYlydDMoj3
         smek+KCDGqrUYvPFhrUeqR5BwY6bAqMCMLEB/Xxhskha0OKbVjcUs5biZ6RDUko4PpUR
         apNnWpRPsubXzXiuZbW1QpN0OgphzevUB3fVLjuvC5bI77qlyB7qoJvlhhHoaYViUPYO
         Aovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849576; x=1797454376;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=PEpOlJ0qjcAnqyJIEVhibUA4Kcpguhtv8rKokvPX24ta8kbWhrF5UyIN6UwoECWH8H
         Z/s4rUsgJvT/HWj+pVJfeWzqrD4HybuOEzM3dW03IiQfrwKluigo4GcwvgF3CQGkRCDk
         PiyXa3yUkjAq8TYGOE2spseB04FSTOHmQj58UPMZKis+a5cmurm34Uv8UKvF1A6nOOlz
         XWxhF+U9UAIPQC+arq8uHPA4j4bN88LPt3pRKCPB7i6IvqocFznNoCm6UNm7Ry6n97fb
         zXgUQooRwr5HK/zX7sE5amWszw09w5+apbQbgBLc0mn3wIA7Ra5zxRDy2Y5/PMrnr+OD
         tWXg==
X-Forwarded-Encrypted: i=1; AL+hErFZHSsVQCyD62Aa47VUTn8fe+h2GTtGqvDp2hLJQN3XpJt7xBJv6UU4pY2hDG6+leRBz5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtiiKPW04Y4gGmyLkMfD8uC5HjcgpHGRUPGxthS24sqmj9OPEe
	feVKdmC7YEbPmgpScFNgKjdq61+NL1kEvejSJAPtskM5o36r5YOsOkg6
X-Gm-Gg: AZFdTZcdZzd1t9VdFN5EmVH6mfc0qd9s867kPnJMPU7PjjC/ZJg2T/6MjzH08RbsnTH
	8Pk4a3pRvjaH4rXHi47Is0w67YutWajgFlCYMPD/PeACBNBZ7/HdWQ2k4mv4id/LvTUsgVVDXvg
	kV453P1qQHzLWfyZE2Un9lJd72g+kEc6dfaydsNwkfp64dkfFyZ2CtLxCDDJA3hMJIHxTzW0mUN
	R1og/+zKwOPeX1p5hQqJz5OlIwWxH8zIdIVMfd832egUFlp6/eXaYEbBeOX/BgF0VjkxJlBTb52
	7KeWUifZsX39/IANxCi3ZxiJWL9dvSKEybPF+RLrANwy+KGtaup+Q3nYLcAfw9hCjIsSY/U4FNT
	7wb8rTyUHM604T5GhQ+gjxY7EUaS1cVHh0IgSdUW67kR/WZlqGGFpW7aDZhwqqW9kIWoO9STteN
	k0ej1tH9sknbLZldCUtYhJD3nE6iodTW9utFN/RNQmuI2DWm7Y5Ck7fr0jVGQk1jJSiRocS49Bd
	XAEmuGa7+VieOXFuXottRsQo9kQ7D7t3qLQGp/6kVZ35q3lD1ruAsdQ13kiZ5G/0XDsqQCW4GuK
	H8Yyj9Hu5OFZHJfsstCKMIbc6QzuJkrmH/we3PCbNCu8OxLxBd2a6wkfm7nkhYXoJ023mCogz6V
	6aujabGrKOU6+Ahe+/CHrqt+8ql5a74ADBQ==
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr1788188137.27.1796849575691;
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm1290768137.7.2026.12.09.12.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:52:52 -0800
Message-Id: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
Cc: <akpm@linux-foundation.org>, <viro@zeniv.linux.org.uk>, <arnd@arndb.de>,
 <seanjc@google.com>, <pbonzini@redhat.com>, <jmattson@google.com>,
 <axboe@kernel.dk>, <chleroy@kernel.org>, <david.laight.linux@gmail.com>,
 <david@kernel.org>, <chris@zankel.net>, <jcmvbkbc@gmail.com>,
 <dinguyen@kernel.org>, <schuster.simon@siemens-energy.com>,
 <dsterba@suse.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <kpsingh@kernel.org>,
 <matt@bobrowski.net>, <peterz@infradead.org>, <mingo@redhat.com>,
 <acme@kernel.org>, <namhyung@kernel.org>, <rostedt@goodmis.org>,
 <mhiramat@kernel.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <io-uring@vger.kernel.org>, <stable@vger.kernel.org>,
 <martin.lau@kernel.org>, <yonghong.song@linux.dev>, <mason@kernel.org>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, <bot+bpf-ci@kernel.org>
In-Reply-To: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org> <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> wrote:
> Thanks, yeah this is a good catch. I'm not sure if changing the return
> value in this edge case is a genuine problem, but I'll add `size == 0`
> checks (two of them) in v4 anyway, unless someone tells me not to.

Pls stop acting over every bot comment :(
-EFAULT is fine.
